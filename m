From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sat, 29 Aug 2020 16:35:38 +0000
Message-ID: <96388.rc479666651@nixpkgs.nixlore.dev>
In-Reply-To: <96388.rc479650791@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev> <96388.rc479650791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#discussion_r479666651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/somafm-cli/default.nix b/pkgs/tools/misc/somafm-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1h5p9qsczgfr450sklh2vkllcpzb7nicbs8ciyvkavh3d7hds0yy";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    install -m0755 -D src/somafm $out/bin/somafm
> +    wrapProgram $out/bin/somafm --prefix PATH ":" ${curl}/bin:${jq}/bin:${mpv}/bin ;

Thats a lot nicer indeed. I added it. Thanks!
