From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: drop writeC
Date: Wed, 25 Aug 2021 11:33:27 +0000
Message-ID: <135642.rc695663928@nixpkgs.nixlore.dev>
In-Reply-To: <135642.patch.982f46985e37@nixpkgs.nixlore.dev>
References: <135642@nixpkgs.nixlore.dev> <135642.patch.982f46985e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135642#discussion_r695663928
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -17,14 +17,6 @@ let
>       if [[ "test" == "test" ]]; then echo "success"; fi
>      '';
>  
> -    c = writeCBin "test-writers-c" { libraries = [ ]; } ''

The test is now also dropped.
