From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Thu, 07 Oct 2021 20:15:47 +0000
Message-ID: <140383.rc724501099@nixpkgs.nixlore.dev>
In-Reply-To: <140383.patch.0b2b0331f0de@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.patch.0b2b0331f0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r724501099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -75,14 +25,13 @@ in stdenvNoCC.mkDerivation rec {
>    dontInstall = true;
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
