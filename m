From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sun, 24 Sep 2023 22:18:26 +0000
Message-ID: <252047.rc1335253338@nixpkgs.nixlore.dev>
In-Reply-To: <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1335253338
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -206,14 +205,15 @@ in
>        rm -r $out/lib/rstudio/{INSTALL,COPYING,NOTICE,README.md,SOURCE,VERSION}
>      '';
>  
> -    meta = with lib; {
> +

```suggestion
```
