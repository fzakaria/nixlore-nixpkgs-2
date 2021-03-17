From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.2.1 -> 1.3.0
Date: Wed, 17 Mar 2021 08:52:18 +0000
Message-ID: <116508.rc595819984@nixpkgs.nixlore.dev>
In-Reply-To: <116508.rc595449099@nixpkgs.nixlore.dev>
References: <116508@nixpkgs.nixlore.dev> <116508.rc595449099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116508#discussion_r595819984
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
>  
>    inherit doCheck;
>    checkPhase = ''
> +    # TODO: reenable this test when fixed

Thank you! :pray:  Updated as suggested.
