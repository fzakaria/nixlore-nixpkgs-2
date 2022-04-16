From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: init at 0.0.2
Date: Sat, 16 Apr 2022 17:37:24 +0000
Message-ID: <167541.rc851653417@nixpkgs.nixlore.dev>
In-Reply-To: <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
References: <167541@nixpkgs.nixlore.dev> <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167541#discussion_r851653417
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mkdir -p $out/bin
> +    cp starfetch $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI star constellations displayer";
> +    homepage = "https://github.com/Haruno19/starfetch";
> +    license = licenses.gpl3Only;

Maybe double check this is Only and not Plus

https://github.com/Haruno19/starfetch/blob/main/LICENSE#L640
