From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] graalvmCEPackages.{js,python,wasm,ruby,llvm}-installable-svm: init at 22.3.1
Date: Tue, 14 Feb 2023 16:17:57 +0000
Message-ID: <216228.rc1106050004@nixpkgs.nixlore.dev>
In-Reply-To: <216228.patch.cce466a58273@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev> <216228.patch.cce466a58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228#discussion_r1106050004
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -109,6 +109,9 @@ let
>      installCheckPhase = ''
>        runHook preInstallCheck
>  
> +      echo "Testing Jshell"
> +      echo '1 + 1' | $out/bin/jshell

Testing if it returns 2 would be cool!
