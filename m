From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 17:00:28 +0000
Message-ID: <141883.rc730287373@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,400 @@
> [...]
> +    description = "A cross-platform application framework for C++";
> +    license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
> +    maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
> +    platforms = platforms.unix;
> +    #broken = stdenv.isDarwin && (compareVersion "5.9.0" < 0);
> +  };
> +
> +}

```suggestion
  };
}
```
