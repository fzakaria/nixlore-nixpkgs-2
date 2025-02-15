From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprime-primenet: init at 30.19
Date: Sat, 15 Feb 2025 09:26:11 +0000
Message-ID: <242600.rc1957075764@nixpkgs.nixlore.dev>
In-Reply-To: <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
References: <242600@nixpkgs.nixlore.dev> <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242600#discussion_r1957075764
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprime-primenet/package.nix b/pkgs/by-name/mp/mprime-primenet/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  meta = with lib; {
> +    description = "Mersenne prime search / System stability tester";
> +    longDescription = ''
> +      MPrime is the Linux command-line interface version of Prime95, to be run
> +      in a text terminal or in a terminal emulator window as a remote shell
> +      client. It is identical to Prime95 in functionality, except it lacks a
> +      graphical user interface.
> +    '';

At the moment these are identical to `mprime`. Both `description` and `longDescription` should indicate the purpose of this package variant
