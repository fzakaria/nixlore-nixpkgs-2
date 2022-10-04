From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proggyfonts: rename name to pname&version
Date: Tue, 04 Oct 2022 13:39:48 +0000
Message-ID: <193937.rc986880465@nixpkgs.nixlore.dev>
In-Reply-To: <193937.patch.4d88bdcc52c1@nixpkgs.nixlore.dev>
References: <193937@nixpkgs.nixlore.dev> <193937.patch.4d88bdcc52c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193937#discussion_r986880465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/proggyfonts/default.nix b/pkgs/data/fonts/proggyfonts/default.nix
> @@ -1,35 +1,41 @@
> [...]
>  
> -  outputHashAlgo = "sha256";
>    outputHashMode = "recursive";
> -  outputHash = "1x196rp3wqjd7m57bgp5kfy5jmj97qncxi1vwibs925ji7dqzfgf";
> +  outputHash = "sha256-7rmP24myiKRX5DvEziw+SVZZvJvlvnVKPU1iPm42KfQ=";
>  
>    meta = with lib; {
>      homepage = "http://upperbounds.net";

```suggestion
    homepage = "https://www.upperbounds.net/";
```
