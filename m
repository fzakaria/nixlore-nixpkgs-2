From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcgroup: 0.42.2 -> 2.0.2
Date: Sun, 21 Aug 2022 02:38:06 +0000
Message-ID: <185260.rc950776400@nixpkgs.nixlore.dev>
In-Reply-To: <185260.patch.47f672f819ad@nixpkgs.nixlore.dev>
References: <185260@nixpkgs.nixlore.dev> <185260.patch.47f672f819ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185260#discussion_r950776400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libcgroup/default.nix b/pkgs/os-specific/linux/libcgroup/default.nix
> @@ -2,13 +2,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1h8s70lm6g7r0wj7j3xgj2g3j9fifvsy2pna6w0j3i5hh42qfms4";
> +    hash = "sha256-o9eXbsgtGhODEbpbEn30RbYfYpXo6xkU5ptU1och5tU=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-o9eXbsgtGhODEbpbEn30RbYfYpXo6xkU5ptU1och5tU=";
```
