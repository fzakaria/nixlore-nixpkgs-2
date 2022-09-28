From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Wed, 28 Sep 2022 20:16:52 +0000
Message-ID: <163583.rc982823706@nixpkgs.nixlore.dev>
In-Reply-To: <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r982823706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +      It's basically like DDR, press arrow when arrow over other arrow.
> +      And uhhh don't die.
> +    '';
> +    homepage = "https://ninja-muffin24.itch.io/funkin";
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ marius851000 ];
> +    broken = stdenv.system != "x86_64-linux";

If every platform other than x86_64-linux is not supported then platforms should be set to that instead of broken.
