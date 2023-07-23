From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 23 Jul 2023 12:46:42 +0000
Message-ID: <238378.rc1271442421@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1271354188@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1271354188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1271442421
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst/default.nix b/pkgs/development/libraries/hfst/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "FST language processing library";
> +    homepage = "https://github.com/hfst/hfst";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ lurkki ];
> +    # Ofborg build error
> +    broken = stdenv.isDarwin;

Doesn't `platforms.unix` include Darwin?
