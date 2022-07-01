From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-graft: init at 0.2.6
Date: Fri, 01 Jul 2022 03:34:22 +0000
Message-ID: <179518.rc911588583@nixpkgs.nixlore.dev>
In-Reply-To: <179518.rc910692108@nixpkgs.nixlore.dev>
References: <179518@nixpkgs.nixlore.dev> <179518.rc910692108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179518#discussion_r911588583
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/go-graft/default.nix b/pkgs/applications/networking/go-graft/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A command-line tool for one-click proxy in your research and development without installing v2ray or anything else";
> +    homepage = "https://github.com/mzz2017/gg";
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ xyenon ];
> +    platforms = platforms.linux;
> +  };

Fixed.
