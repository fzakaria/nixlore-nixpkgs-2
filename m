From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chars: init at 0.5.0
Date: Wed, 11 Nov 2020 00:41:17 +0000
Message-ID: <103363.rc520964646@nixpkgs.nixlore.dev>
In-Reply-To: <103363.patch.b2acf96e8075@nixpkgs.nixlore.dev>
References: <103363@nixpkgs.nixlore.dev> <103363.patch.b2acf96e8075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103363#discussion_r520964646
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chars/default.nix b/pkgs/tools/text/chars/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv

`stdenv` is never used, just the `lib` attribute for the meta section.
```suggestion
{ lib
```
