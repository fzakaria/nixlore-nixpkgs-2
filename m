From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kube-linter: 0.2.6 -> 0.3.0
Date: Fri, 13 May 2022 14:27:27 +0000
Message-ID: <172853.rc872462516@nixpkgs.nixlore.dev>
In-Reply-To: <172853.patch.745f9c45d308@nixpkgs.nixlore.dev>
References: <172853@nixpkgs.nixlore.dev> <172853.patch.745f9c45d308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172853#discussion_r872462516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-linter/default.nix b/pkgs/development/tools/kube-linter/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "kube-linter";
> -  version = "0.2.6";
> +  version = "0.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "stackrox";
>      repo = pname;
>      rev = "${version}";

```suggestion
    rev = version;
```
