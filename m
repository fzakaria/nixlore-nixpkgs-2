From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.1.6 -> 4.2.0
Date: Sun, 19 Mar 2023 19:58:02 +0000
Message-ID: <217069.rc1141459619@nixpkgs.nixlore.dev>
In-Reply-To: <217069.patch.043b2de66ea7@nixpkgs.nixlore.dev>
References: <217069@nixpkgs.nixlore.dev> <217069.patch.043b2de66ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217069#discussion_r1141459619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
> @@ -80,5 +78,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ austinbutler ];
>      platforms = lib.platforms.linux;
> +    broken = stdenv.isLinux && stdenv.isAarch64;

Please add a very short comment why it was marked broken,
