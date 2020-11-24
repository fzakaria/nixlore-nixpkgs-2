From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img-cat: init at 1.2.0
Date: Tue, 24 Nov 2020 01:10:27 +0000
Message-ID: <101937.rc529097699@nixpkgs.nixlore.dev>
In-Reply-To: <101937.patch.ff7f34e7bf59@nixpkgs.nixlore.dev>
References: <101937@nixpkgs.nixlore.dev> <101937.patch.ff7f34e7bf59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101937#discussion_r529097699
X-GitHub-Login: SuperSandro2000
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

This is not required for buildGoModule.
