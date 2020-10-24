From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Sat, 24 Oct 2020 12:49:37 +0000
Message-ID: <101446.rc511437646@nixpkgs.nixlore.dev>
In-Reply-To: <101446.patch.ec38b50c6779@nixpkgs.nixlore.dev>
References: <101446@nixpkgs.nixlore.dev> <101446.patch.ec38b50c6779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446#discussion_r511437646
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ptcollab/default.nix b/pkgs/applications/audio/ptcollab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    homepage = "https://yuxshao.github.io/ptcollab/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = platforms.all;
> +    # Requires Qt5.15
> +    broken = stdenv.hostPlatform.isDarwin;
> +  };
> +}

(just a pet peeve, [in nixpkgs files should end with a newline](https://github.com/NixOS/nixpkgs/blob/303e7d6ef419230eeadcca63f42c32ba96536284/.editorconfig#L7))
