From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunwait: init at 20201026
Date: Fri, 19 Mar 2021 09:19:06 +0000
Message-ID: <116762.rc597518896@nixpkgs.nixlore.dev>
In-Reply-To: <116762.rc597237799@nixpkgs.nixlore.dev>
References: <116762@nixpkgs.nixlore.dev> <116762.rc597237799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116762#discussion_r597518896
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sunwait/default.nix b/pkgs/applications/misc/sunwait/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 sunwait -t $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Calculates sunrise or sunset times with civil, nautical, astronomical and custom twilights";
> +    homepage = "https://github.com/risacher/sunwait";
> +    license = licenses.gpl3;

I can't find anything about it being gpl3 or newer so I choose the conservative approach of gpl3only.
