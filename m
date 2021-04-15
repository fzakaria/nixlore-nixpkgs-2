From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocomp: 2019-03-12 -> unstable-2021-04-06
Date: Thu, 15 Apr 2021 15:00:58 +0000
Message-ID: <119512.rc614148927@nixpkgs.nixlore.dev>
In-Reply-To: <119512.patch.33ffc32fb4f8@nixpkgs.nixlore.dev>
References: <119512@nixpkgs.nixlore.dev> <119512.patch.33ffc32fb4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119512#discussion_r614148927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/neocomp/default.nix b/pkgs/applications/window-managers/neocomp/default.nix
> @@ -16,27 +16,33 @@
> [...]
> -  version = "2019-03-12";
> +  pname = "neocomp";
> +  version = "unstable-2021-04-06";
>  
>    src = fetchFromGitHub {
>      inherit rev;
>      owner  = "DelusionalLogic";
>      repo   = "NeoComp";

```suggestion
    repo   = "NeoComp";
    rev = "ccd340d7b2dcd3f828aff958a638cc23686aee6f";
```
