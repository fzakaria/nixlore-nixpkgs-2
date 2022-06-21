From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Tue, 21 Jun 2022 01:57:36 +0000
Message-ID: <178252.rc902096979@nixpkgs.nixlore.dev>
In-Reply-To: <178252.r1012876185@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.r1012876185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r902096979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/remove-speedometer.patch b/pkgs/applications/misc/hollywood/remove-speedometer.patch
> @@ -0,0 +1,31 @@
> +diff --git a/lib/hollywood/speedometer b/lib/hollywood/speedometer

Instead of using a black hole patch, use a `postPatch` inside default.nix.

Something like `rm undesired-files` should suffice, instead of this code duplication.
