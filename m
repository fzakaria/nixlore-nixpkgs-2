From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: 20210621 -> 20220208
Date: Tue, 04 Jan 2022 17:42:47 +0000
Message-ID: <153484.rc778270872@nixpkgs.nixlore.dev>
In-Reply-To: <153484.patch.09c4dcb0cef7@nixpkgs.nixlore.dev>
References: <153484@nixpkgs.nixlore.dev> <153484.patch.09c4dcb0cef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153484#discussion_r778270872
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bmake/default.nix b/pkgs/development/tools/build-managers/bmake/default.nix
> @@ -89,15 +90,14 @@ stdenv.mkDerivation rec {
> [...]
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ thoughtpolice AndersonTorres ];
> +    platforms = platforms.unix;
>    };
> +
> +  passthru.tests.bmakeMusl = pkgsMusl.bmake;
>  }
> +# TODO: report the quirks and patches to bmake devteam (especially the Musl one)

I think this sort of thing is better tracked in a GitHub issue — it's basically invisible here, especially at the bottom of the file.
