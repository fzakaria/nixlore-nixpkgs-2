From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netsniff-ng: 0.6.7 -> 0.6.8
Date: Mon, 11 Jan 2021 21:48:12 +0000
Message-ID: <109049.rc555361402@nixpkgs.nixlore.dev>
In-Reply-To: <109049.patch.dd910184f763@nixpkgs.nixlore.dev>
References: <109049@nixpkgs.nixlore.dev> <109049.patch.dd910184f763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109049#discussion_r555361402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
> @@ -1,23 +1,53 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkgconfig makeWrapper bison flex ];
> +  nativeBuildInputs = [
> +    bison
> +    flex
> +    makeWrapper
> +    pkgconfig

```suggestion
    pkg-config
```
