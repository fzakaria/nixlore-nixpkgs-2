From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Fri, 09 Apr 2021 00:28:07 +0000
Message-ID: <114776.rc610231001@nixpkgs.nixlore.dev>
In-Reply-To: <114776.patch.c9b141a3b260@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev> <114776.patch.c9b141a3b260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#discussion_r610231001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -24,21 +25,30 @@
> [...]
>      repo = "MEGAsync";
>      rev = "v${version}_Linux";
> -    sha256 = "0rr1jjy0n5bj1lh6xi3nbbcikvq69j3r9qnajp4mhywr5izpccvs";
> +    sha256 = "1xggca7283943070mmpsfhh7c9avy809h0kgmf7497f4ca5zkg2y";
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs =

```suggestion
  nativeBuildInputs = [
```
