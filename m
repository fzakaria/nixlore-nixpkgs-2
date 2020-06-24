From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Wed, 24 Jun 2020 21:50:46 +0000
Message-ID: <91255.rc445192067@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc444837465@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc444837465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r445192067
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    url = "https://github.com/icsharpcode/AvaloniaILSpy/releases/download/v${version}/ILSpy-linux-x64-Release.zip";
> +    sha256 = "1p1fkdkpbcqj2q4n7y241lzx98w33vmh4n2gahw7lbrrg1p7rxxa";
> +  };
> +
> +  installPhase = ''
> +    chmod a+x ILSpy
> +    mkdir -p $out/bin $out/share/applications
> +    cp ${./ILSpy.ico} $out/share/ILSpy.ico

done in 2d064c120915267b65d41a1d9f3ddd51021db4da
