From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pitch-black: init at unstable-2019-07-23
Date: Mon, 24 Jan 2022 23:01:43 +0000
Message-ID: <156622.rc791220971@nixpkgs.nixlore.dev>
In-Reply-To: <156622.patch.bfd390de10c5@nixpkgs.nixlore.dev>
References: <156622@nixpkgs.nixlore.dev> <156622.patch.bfd390de10c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156622#discussion_r791220971
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pitch-black/default.nix b/pkgs/data/themes/pitch-black/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation rec{
> +  pname = "Pitch-Black";

A bit more consistent in nixpkgs:
```suggestion
  pname = "pitch-black";
```
That's not a must though, i just think it looks a bit nicer.
