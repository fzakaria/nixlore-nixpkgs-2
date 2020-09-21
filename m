From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f3: clean-ups and compile on darwin
Date: Mon, 21 Sep 2020 12:40:00 +0000
Message-ID: <98365.rc492011150@nixpkgs.nixlore.dev>
In-Reply-To: <98365.rc491876952@nixpkgs.nixlore.dev>
References: <98365@nixpkgs.nixlore.dev> <98365.rc491876952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98365#discussion_r492011150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
> @@ -1,38 +1,57 @@
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "Fight Flash Fraud";
>      homepage = "http://oss.digirati.com.br/f3/";
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.linux;
> -    maintainers = with stdenv.lib.maintainers; [ makefu ];
> +    license = licenses.gpl3Plus;

https://github.com/AltraMayor/f3/issues/148#issuecomment-696075581
