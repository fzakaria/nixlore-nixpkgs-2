From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: 2.0.0 -> 2.0.1
Date: Mon, 12 Jul 2021 02:13:49 +0000
Message-ID: <129983.rc667581766@nixpkgs.nixlore.dev>
In-Reply-To: <129983.patch.75ddba8222da@nixpkgs.nixlore.dev>
References: <129983@nixpkgs.nixlore.dev> <129983.patch.75ddba8222da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129983#discussion_r667581766
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {

Would love to have this to be using `stdenvNoCC`
```suggestion
stdenvNoCC.mkDerivation rec {
```
