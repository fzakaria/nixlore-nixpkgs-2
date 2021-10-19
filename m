From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 12:27:46 +0000
Message-ID: <141883.rc731810952@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc731594435@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc731594435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731810952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -181,6 +181,10 @@ stdenv.mkDerivation {
>      done
>    '';
>  
> +  preBuild = ''
> +    echo 'note: the build is silent. please wait'

Would it be a good idea to set this for ninja by default?
