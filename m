From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yle-dl: 2.31 -> 20200807
Date: Tue, 27 Oct 2020 14:03:42 +0000
Message-ID: <100191.rc512718808@nixpkgs.nixlore.dev>
In-Reply-To: <100191.rc512603430@nixpkgs.nixlore.dev>
References: <100191@nixpkgs.nixlore.dev> <100191.rc512603430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100191#discussion_r512718808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
> @@ -1,29 +1,29 @@
> [...]
>    meta = with stdenv.lib; {
>      description = "Downloads videos from Yle (Finnish Broadcasting Company) servers";
>      homepage = "https://aajanki.github.io/yle-dl/";
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.dezgeg ];
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ dezgeg SuperSandro2000 ];
>      platforms = platforms.linux;

Good catch. I already added the commit and we wait until php is fixed.
