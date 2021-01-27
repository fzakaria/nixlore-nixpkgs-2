From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-install: init at 2.6.8
Date: Wed, 27 Jan 2021 10:37:56 +0000
Message-ID: <110923.rc565202019@nixpkgs.nixlore.dev>
In-Reply-To: <110923.rc565200791@nixpkgs.nixlore.dev>
References: <110923@nixpkgs.nixlore.dev> <110923.rc565200791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110923#discussion_r565202019
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcode-install/default.nix b/pkgs/development/tools/xcode-install/default.nix
> @@ -0,0 +1,15 @@
> +{ bundlerApp }:

Ah, you're right, didn't change this after adding the metadata. Whoops!
