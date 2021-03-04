From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 00:52:00 +0000
Message-ID: <115016.rc586926481@nixpkgs.nixlore.dev>
In-Reply-To: <115016.patch.7a7b2c47cb82@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.patch.7a7b2c47cb82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r586926481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvera/default.nix b/pkgs/development/python-modules/pyvera/default.nix
> @@ -13,24 +13,16 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "0yi2cjd3jag95xa0k24f7d7agi26ywb3219a0j0k8l2nsx2sdi87";
> +    sha256 = "0vh82bwgbq93jrwi9q4da534paknpak8hxi4wwlxh3qcvnpy1njv";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
