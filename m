From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img-cat: init at 1.2.0
Date: Wed, 25 Nov 2020 01:56:44 +0000
Message-ID: <101937.rc530057992@nixpkgs.nixlore.dev>
In-Reply-To: <101937.rc529097699@nixpkgs.nixlore.dev>
References: <101937@nixpkgs.nixlore.dev> <101937.rc529097699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101937#discussion_r530057992
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/img-cat/default.nix b/pkgs/applications/graphics/img-cat/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "191gi4c5jk8p9xvbm1cdhk5yi8q2cp2jvjq1sgxqw1ad0lppwhg2";
> +
> +  meta = with lib; {
> +    description = "A tool to output images as RGB ANSI graphics on the terminal";
> +    homepage = "https://github.com/trashhalo/imgcat";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ penguwin ];
> +    platforms = platforms.unix;

removed `platforms` :+1:
