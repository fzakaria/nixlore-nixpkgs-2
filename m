From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: init at 4.0.3
Date: Fri, 06 May 2022 20:40:27 +0000
Message-ID: <171814.rc867202887@nixpkgs.nixlore.dev>
In-Reply-To: <171814.rc866986453@nixpkgs.nixlore.dev>
References: <171814@nixpkgs.nixlore.dev> <171814.rc866986453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171814#discussion_r867202887
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pls/default.nix b/pkgs/tools/misc/pls/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    pyyaml
> +    rich
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://dhruvkb.github.io/pls/";
> +    description = "pls is a prettier and powerful ls for the pros";
> +    license = licenses.gpl3;

Interesting, I based the license line on https://github.com/dhruvkb/pls/blob/main/LICENSE, which just says gpl3
