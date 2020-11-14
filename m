From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 9.1.2 -> 9.2
Date: Sat, 14 Nov 2020 12:01:07 +0000
Message-ID: <103750.rc523412269@nixpkgs.nixlore.dev>
In-Reply-To: <103750.patch.80ceb60cb16d@nixpkgs.nixlore.dev>
References: <103750@nixpkgs.nixlore.dev> <103750.patch.80ceb60cb16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103750#discussion_r523412269
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -16,11 +16,11 @@
>  
>  in stdenv.mkDerivation {
>  
> -  name = "ghidra-9.1.2";
> +  name = "ghidra-9.2";

```suggestion
  pname = "ghidra";
  version = "9.2";
  versiondate = "20201113";
```
