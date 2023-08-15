From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.27 -> 0.6.30
Date: Tue, 15 Aug 2023 06:29:47 +0000
Message-ID: <249097.rc1294239483@nixpkgs.nixlore.dev>
In-Reply-To: <249097.rc1294003803@nixpkgs.nixlore.dev>
References: <249097@nixpkgs.nixlore.dev> <249097.rc1294003803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249097#discussion_r1294239483
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -1,33 +1,35 @@
> [...]
> -      homepage = "https://nuclear.js.org/";
> -      license = licenses.agpl3Plus;
> -      maintainers = with maintainers; [NotAShelf ivar];
> -      platforms = ["x86_64-linux"];
> -    };
> -  }
> +  meta = with lib; {
> +    mainProgram = "${pname}-${version}";

Could you elaborate on "properly"? Is there a specific order to be followed?
