From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgcrypt: init at 1.1.1
Date: Fri, 28 May 2021 09:57:20 +0000
Message-ID: <124248.rc641426575@nixpkgs.nixlore.dev>
In-Reply-To: <124248.patch.7c9bfb3f2c2c@nixpkgs.nixlore.dev>
References: <124248@nixpkgs.nixlore.dev> <124248.patch.7c9bfb3f2c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124248#discussion_r641426575
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/imgcrypt/default.nix b/pkgs/applications/virtualization/imgcrypt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Image encryption library and command line tool";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    inherit (src.meta) homepage;

Personally I'm not a huge fan of this pattern as it requires additional effort to get to the upstream location from git.
