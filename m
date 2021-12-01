From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch packages away from electron_12
Date: Wed, 01 Dec 2021 22:41:24 +0000
Message-ID: <148182.rc760626285@nixpkgs.nixlore.dev>
In-Reply-To: <148182.patch.53ded9e4caff@nixpkgs.nixlore.dev>
References: <148182@nixpkgs.nixlore.dev> <148182.patch.53ded9e4caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148182#discussion_r760626285
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -5,7 +5,7 @@
>  , util-linux
>  , bash
>  , makeWrapper
> -, electron_12
> +, electron_14

Would be good to move it to `all-packages.nix` like others.
