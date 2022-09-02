From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:40:03 +0000
Message-ID: <188272.rc961304797@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958608686@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958608686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961304797
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/symlink/symlink.go b/pkgs/build-support/go/gomod2nix/symlink/symlink.go
> @@ -0,0 +1,103 @@
> +package main

Thanks for this, it's much cleaner!

As I want this to be compatible with lower Go versions too I've slightly changed the type signatures not to use generics.
