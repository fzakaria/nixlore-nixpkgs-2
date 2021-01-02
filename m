From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Sat, 02 Jan 2021 19:22:31 +0000
Message-ID: <108092.rc550912311@nixpkgs.nixlore.dev>
In-Reply-To: <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
References: <108092@nixpkgs.nixlore.dev> <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108092#discussion_r550912311
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Mind-mapping software";
> +    homepage = "https://freeplane.org/";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

Considering this is a Java package, it should work in macOS too right :thinking: ?
