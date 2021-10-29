From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khronos: 3.6.0 -> 3.6.1
Date: Fri, 29 Oct 2021 13:38:21 +0000
Message-ID: <143636.rc739241422@nixpkgs.nixlore.dev>
In-Reply-To: <143636.patch.7bb169758860@nixpkgs.nixlore.dev>
References: <143636@nixpkgs.nixlore.dev> <143636.patch.7bb169758860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143636#discussion_r739241422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/khronos/default.nix b/pkgs/applications/office/khronos/default.nix
> @@ -65,5 +62,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ xiorcale ] ++ teams.pantheon.members;
>      platforms = platforms.linux;
>      license = licenses.gpl3Plus;
> +    mainProgram = "io.github.lainsce.Khronos";

That is a really weird binary name I must admit.
