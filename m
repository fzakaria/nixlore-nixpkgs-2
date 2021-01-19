From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] itch: init at version v1.24.0
Date: Tue, 19 Jan 2021 20:37:21 +0000
Message-ID: <110012.rc560479728@nixpkgs.nixlore.dev>
In-Reply-To: <110012.patch.49b4917e6b28@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev> <110012.patch.49b4917e6b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012#discussion_r560479728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  #   '';
> +  # };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://itch.io";
> +    description =
> +      "A desktop application that you can download and run games from itch.io with.";
> +    license = licenses.mit;

Missing maintainers.
