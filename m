From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Sat, 09 Jul 2022 00:55:23 +0000
Message-ID: <179582.rc917200104@nixpkgs.nixlore.dev>
In-Reply-To: <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev> <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#discussion_r917200104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,49 +1,49 @@
> [...]
> -          else if stdenv.hostPlatform.system == "i686-linux" then false
> -          else throw "Parallels Tools for Linux only support {x86-64,i686}-linux targets";
> -in
>  stdenv.mkDerivation rec {
> -  version = "${prl_major}.2.1-41615";
> -  prl_major = "12";
> +  version = "${prl_major}.1.4-51567";
> +  prl_major = "17";

```suggestion
  version = "17.1.4-51567";
```

We can get prl_major like this:
```
nix-repl> lib.versions.major "17.1.4-51567"
"17"
```
