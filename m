From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibletime: 2.11.2 -> 3.0
Date: Tue, 01 Jun 2021 12:43:24 +0000
Message-ID: <125162.rc643066900@nixpkgs.nixlore.dev>
In-Reply-To: <125162.rc642789230@nixpkgs.nixlore.dev>
References: <125162@nixpkgs.nixlore.dev> <125162.rc642789230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125162#discussion_r643066900
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bibletime/default.nix b/pkgs/applications/misc/bibletime/default.nix
> @@ -1,30 +1,45 @@
> [...]
> +  preConfigure = ''
>      export CLUCENE_HOME=${clucene_core};
>      export SWORD_HOME=${sword};
>    '';
>  
> -  cmakeFlags = [ "-DUSE_QT_WEBKIT=ON" "-DCMAKE_BUILD_TYPE=Debug" ];
> +  cmakeFlags = [
> +    "-DUSE_QT_WEBKIT=ON"

@veprbl Removed
