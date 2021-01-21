From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.CoreFoundation: update to swift newest version
Date: Thu, 21 Jan 2021 15:52:03 +0000
Message-ID: <110357.rc561990462@nixpkgs.nixlore.dev>
In-Reply-To: <110357.patch.128adaa3e233@nixpkgs.nixlore.dev>
References: <110357@nixpkgs.nixlore.dev> <110357.patch.128adaa3e233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110357#discussion_r561990462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/foundation/default.nix b/pkgs/os-specific/darwin/swift-corelibs/foundation/default.nix
> @@ -10,71 +10,70 @@ let
> [...]
> +    rev    = "${version}-RELEASE";
> +    sha256 = "1fd0djza84rdh4jw7kw0kgm22r7jmga6zx1drzpymvpqyscxqsdq";
>    };
>  
> -  nativeBuildInputs = [ ninja python3 ];
> -  buildInputs = [ curl libxml2 objc4 ICU ];
> +  patches = [
> +    (fetchpatch {

Can you add comments why we need this?
