From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 18:20:56 +0000
Message-ID: <141883.rc743887464@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc743715428@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc743715428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743887464
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    #cd sources/${pname}
> +  '';
> +
> +  configurePhase = ":";
> +
> +  buildPhase = ''
> +    echo buildPhase

WIP
