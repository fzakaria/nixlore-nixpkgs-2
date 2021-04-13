From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Tue, 13 Apr 2021 01:42:29 +0000
Message-ID: <118269.rc612069630@nixpkgs.nixlore.dev>
In-Reply-To: <118269.rc611986456@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.rc611986456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r612069630
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
> @@ -11,11 +11,18 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>    buildInputs = [ fuse ];
>  
> +  postPatch = ''

Fixed.
