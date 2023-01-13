From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Fri, 13 Jan 2023 04:23:47 +0000
Message-ID: <210324.rc1068912685@nixpkgs.nixlore.dev>
In-Reply-To: <210324.patch.aea9b201cbbe@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev> <210324.patch.aea9b201cbbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#discussion_r1068912685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -59,16 +38,20 @@ stdenv.mkDerivation rec {
>      export HOME=$TMPDIR;
>    '';
>  
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
