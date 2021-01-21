From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexosip: 4.1.0 -> 5.2.0
Date: Thu, 21 Jan 2021 00:02:11 +0000
Message-ID: <110231.rc561404124@nixpkgs.nixlore.dev>
In-Reply-To: <110231.patch.fdafac8b00c8@nixpkgs.nixlore.dev>
References: <110231@nixpkgs.nixlore.dev> <110231.patch.fdafac8b00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110231#discussion_r561404124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exosip/default.nix b/pkgs/development/libraries/exosip/default.nix
> @@ -2,23 +2,16 @@
> [...]
> +    sha256 = "09bj7cm6mk8yr68y5a09a625x10ql6an3zi4pj6y1jbkhpgqibp3";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libosip openssl ];
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
