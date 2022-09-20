From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Tue, 20 Sep 2022 21:42:33 +0000
Message-ID: <191729.rc975839244@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r975839244
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,147 @@
> [...]
> +      database support, HTML viewing and printing, and much more.
> +    '';
> +    license = licenses.wxWindows;
> +    maintainers = with maintainers; [ tfmoraes ];
> +    platforms = platforms.unix;
> +  };
> +
> +  passthru = {

You should move this to above `meta`, having that at the bottom of your derivation is the standard.
