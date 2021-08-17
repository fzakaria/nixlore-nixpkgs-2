From: "l3gacyb3ta" <l3gacyb3ta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Tue, 17 Aug 2021 13:25:15 +0000
Message-ID: <134375.rc690367622@nixpkgs.nixlore.dev>
In-Reply-To: <134375.rc689993433@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev> <134375.rc689993433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#discussion_r690367622
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1546,6 +1546,10 @@ with pkgs;
>  
>    fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
>  
> +  gay = callPackage ../tools/misc/gay {
> +    inherit (python38Packages) buildPythonPackage fetchPypi;

Should be!
