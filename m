From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsrx: 1.0.0 -> 1.0.2
Date: Sat, 16 Jul 2022 02:14:07 +0000
Message-ID: <181496.rc922611759@nixpkgs.nixlore.dev>
In-Reply-To: <181496.patch.79d4e41e6473@nixpkgs.nixlore.dev>
References: <181496@nixpkgs.nixlore.dev> <181496.patch.79d4e41e6473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181496#discussion_r922611759
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +    sha256 = "sha256-hzfpjunP20WCt3erYu7AO7A3nz+UMKdFzWUA5jASbVA=";
>    };
>  
> -  cargoSha256 = "sha256-5h+ou9FLCG/WWMEQPsCTa1q+PovxUJs+6lzQ0L2bKIs=";
> +  cargoSha256 = "sha256-bRStmz2sJnhCKpvoQfc/ZP9B2ZdNHYNEHd+wZErdS1Y=";
>  
>    passthru = {
>      updateScript = gitUpdater {

Please don't use gitUpdater for this package, it doesn't handle cargoSha256 and will prevent r-ryantm from opening a correct PR for this. https://r.ryantm.com/log/updatescript/fsrx/2022-07-14.log
