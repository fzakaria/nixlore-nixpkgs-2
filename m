From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: add DICOM validation tests
Date: Mon, 25 Apr 2022 18:11:38 +0000
Message-ID: <170299.rc857898826@nixpkgs.nixlore.dev>
In-Reply-To: <170299.patch.c9019ecc383b@nixpkgs.nixlore.dev>
References: <170299@nixpkgs.nixlore.dev> <170299.patch.c9019ecc383b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170299#discussion_r857898826
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -55,6 +56,42 @@ stdenv.mkDerivation rec {
>      "-DZLIB_IMPLEMENTATION=Cloudflare"
>    ];
>  
> +  passthru.tests = {

It's worth surfacing that the upstream project fetches the latest version of these repositories every CI run:

https://github.com/rordenlab/dcm2niix/blob/002ebcdb9b2a87de7b883e9ddada3963a1cc2327/.travis.yml#L23-L25
