From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Tue, 19 Sep 2023 19:33:06 +0000
Message-ID: <256115.rc1330616865@nixpkgs.nixlore.dev>
In-Reply-To: <256115@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#discussion_r1330616865
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanoflann/generic-cmake.nix b/pkgs/development/libraries/nanoflann/generic-cmake.nix
> @@ -0,0 +1,54 @@
> +{ lib

Too much work to keep a special case.

An overrideAttrs, or even a mere copy-paste, is better suited for this.
