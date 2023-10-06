From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a4term: rename package to `a4`
Date: Fri, 06 Oct 2023 20:23:42 +0000
Message-ID: <259018.rc1349290503@nixpkgs.nixlore.dev>
In-Reply-To: <259018.r1662749827@nixpkgs.nixlore.dev>
References: <259018@nixpkgs.nixlore.dev> <259018.r1662749827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259018#discussion_r1349290503
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/a4/default.nix b/pkgs/tools/misc/a4/default.nix
> @@ -6,12 +6,12 @@
> [...]
> +  pname = "a4";
>    version = "0.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "rpmohn";
> -    repo = "a4";
> +    repo = pname;
>      rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
