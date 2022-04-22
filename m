From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: enable tests
Date: Fri, 22 Apr 2022 14:20:56 +0000
Message-ID: <169051.rc856281801@nixpkgs.nixlore.dev>
In-Reply-To: <169051.rc851822056@nixpkgs.nixlore.dev>
References: <169051@nixpkgs.nixlore.dev> <169051.rc851822056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169051#discussion_r856281801
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -37,6 +37,22 @@ stdenv.mkDerivation rec {
>      hash = "sha256-G4wL5DDbX0FqaA4cnOlVLZ25ObN8dNsRtxyas29tpDA=";
>    };
>  
> +  postPatch = ''

I'm fine either way -- I like the steps in logical order, but I also understand the desire to keep patches simpler.
