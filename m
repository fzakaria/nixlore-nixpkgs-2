From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper: 3.1.4 -> 3.2.0
Date: Fri, 04 Feb 2022 14:54:15 +0000
Message-ID: <158124.rc799535514@nixpkgs.nixlore.dev>
In-Reply-To: <158124.patch.977514def2fd@nixpkgs.nixlore.dev>
References: <158124@nixpkgs.nixlore.dev> <158124.patch.977514def2fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158124#discussion_r799535514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -15,11 +15,11 @@ let
> [...]
>    pname = "hyper";
> -  version = "3.1.5";
> +  version = "3.2.0";
>  
>    src = fetchurl {
>      url = "https://github.com/vercel/hyper/releases/download/v${version}/hyper_${version}_amd64.deb";
> -    sha256 = "sha256-Pgu09QvP1PnZ13omQlQLVHr3NayhFaQndmsQdLM+W90=";
> +    sha256 = "sha256:1ryw3315x0lb60j8nzz78h7zd36r2l1j39hnlfav0p7nq8dhqbpm";

```suggestion
    sha256 = "1ryw3315x0lb60j8nzz78h7zd36r2l1j39hnlfav0p7nq8dhqbpm";
```
