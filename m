From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Wed, 12 Apr 2023 15:08:16 +0000
Message-ID: <223712.rc1164276162@nixpkgs.nixlore.dev>
In-Reply-To: <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1164276162
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -4,9 +4,24 @@
>  , nix-update-script
>  , pyrosimple
>  , testers
> +, buildPythonPackage
> +, bencode-py
> +, APScheduler

Pretty sure this should be `apscheduler`
Fixing this should fix the ofborg failure.
