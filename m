From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget: 6.3.1.1 -> 6.6.1.2, move out of dotnetPackages
Date: Tue, 26 Sep 2023 19:20:28 +0000
Message-ID: <255386.rc1337677689@nixpkgs.nixlore.dev>
In-Reply-To: <255386.rc1337590505@nixpkgs.nixlore.dev>
References: <255386@nixpkgs.nixlore.dev> <255386.rc1337590505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255386#discussion_r1337677689
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget/package.nix b/pkgs/by-name/nu/nuget/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/${attrs.pname}

done
