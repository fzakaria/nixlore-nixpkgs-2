From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect: 1.4.8 -> 1.4.9
Date: Wed, 25 Jan 2023 12:11:46 +0000
Message-ID: <212587.rc1086561272@nixpkgs.nixlore.dev>
In-Reply-To: <212587.patch.464e87c40d8a@nixpkgs.nixlore.dev>
References: <212587@nixpkgs.nixlore.dev> <212587.patch.464e87c40d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212587#discussion_r1086561272
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -1,22 +1,19 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "yuezk";
> -    repo = "GlobalProtect-openconnect";
> -    fetchSubmodules = true;
> -    rev = "v${version}";
> -    sha256 = "sha256-PQAlGeHVayImKalCNv2SwPcxD0ts4BVSqeo1hKYmnMA=";
> +  src = builtins.fetchTarball {

```suggestion
  src = fetchurl {
```
