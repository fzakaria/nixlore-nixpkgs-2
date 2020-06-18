From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: add patch for CVE-2020-12762
Date: Thu, 18 Jun 2020 00:59:48 +0000
Message-ID: <90688.rc441911186@nixpkgs.nixlore.dev>
In-Reply-To: <90688.patch.d3e1b77ac3d3@nixpkgs.nixlore.dev>
References: <90688@nixpkgs.nixlore.dev> <90688.patch.d3e1b77ac3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90688#discussion_r441911186
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-c/default.nix b/pkgs/development/libraries/json-c/default.nix
> @@ -7,6 +7,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0ch1v18wk703bpbyzj7h1mkwvsw4rw4qdwvgykscypvqq10678ll";
>    };
>  
> +  patches = [

can you link to https://nvd.nist.gov/vuln/detail/CVE-2020-12762?
