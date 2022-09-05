From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darknet: init at 2022-05-05
Date: Mon, 05 Sep 2022 13:31:37 +0000
Message-ID: <170794.rc962912127@nixpkgs.nixlore.dev>
In-Reply-To: <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
References: <170794@nixpkgs.nixlore.dev> <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170794#discussion_r962912127
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/darknet/default.nix b/pkgs/misc/darknet/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    done
> +    ln -s $src $out/src
> +  '';
> +
> +  meta = with lib; {
> +    description = " Open source neural networks in C";
> +    homepage = "https://pjreddie.com/darknet/";
> +    license = licenses.unfree; # i am not sure

Please be sure.
