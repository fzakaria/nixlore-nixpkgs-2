From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tcl-fcgi: init at 0.5.0
Date: Tue, 16 May 2023 11:57:50 +0000
Message-ID: <232208.rc1195052839@nixpkgs.nixlore.dev>
In-Reply-To: <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
References: <232208@nixpkgs.nixlore.dev> <232208.patch.84df5962f71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232208#discussion_r1195052839
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "Tcl interface for the FastCGI protocol";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ nat-418 ];
> +  };
> +}
> +
> +

Please, remove the trailing line breaks
```suggestion
```
