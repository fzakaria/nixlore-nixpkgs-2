From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 28 Jun 2023 14:31:26 +0000
Message-ID: <240329.rc1245318186@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1245172556@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1245172556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1245318186
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, poetry2nix, lib }:
> +poetry2nix.mkPoetryApplication rec {

I've got pycryptodomex in the attribute set and in the nativeBuildInputs but it complains that it could not find a version that is satisfactory: pycryptodomex<3.15.0,>=3.14.1.
I tried overriding but that did not seem to work.
