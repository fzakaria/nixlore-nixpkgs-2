From: "wdavidw" <wdavidw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dancing-script: init at 2.0
Date: Mon, 28 Mar 2022 16:21:20 +0000
Message-ID: <166057.rc836615273@nixpkgs.nixlore.dev>
In-Reply-To: <166057.rc836515061@nixpkgs.nixlore.dev>
References: <166057@nixpkgs.nixlore.dev> <166057.rc836515061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166057#discussion_r836615273
X-GitHub-Login: wdavidw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dancing-script/default.nix b/pkgs/data/fonts/dancing-script/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "impallari";
> +    repo = "DancingScript";
> +    rev = "f7f54bc1b8836601dae8696666bfacd306f77e34";
> +    sha256 = "B9oAZFPH3dG/Nt5FfKfFVJYtfUKGK0AXNkQHRC7IgdU=";
> +  };
> +
> +  installPhase = ''
> +    install -m444 -Dt $out/share/fonts/truetype fonts/ttf/*.ttf

I was kind of questioning myself whether I should explore this approach. Thanks to your comment, I understand it was not such a bad idea and found an example in the source code as an example.
