From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Tue, 28 Nov 2023 15:49:57 +0000
Message-ID: <254337.rc1407993133@nixpkgs.nixlore.dev>
In-Reply-To: <254337.r1753257495@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev> <254337.r1753257495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1407993133
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/test.nix b/pkgs/by-name/ma/maid/test.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, maid }:
> +
> +stdenv.mkDerivation {

`runCommandLocal` seems to make better sense here, as you use `name` and set `dontUnpack`, `dontConfigure`, 'dontInstall` to `true`.
