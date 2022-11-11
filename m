From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-desktop-manager: 0.9.1 -> 2022.5, rename to RESP.app
Date: Fri, 11 Nov 2022 12:54:49 +0000
Message-ID: <200557.rc1020195158@nixpkgs.nixlore.dev>
In-Reply-To: <200557.rc1020098391@nixpkgs.nixlore.dev>
References: <200557@nixpkgs.nixlore.dev> <200557.rc1020098391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200557#discussion_r1020195158
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resp-app/default.nix b/pkgs/applications/misc/resp-app/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  meta = with lib; {
> +    broken = (stdenv.isLinux && stdenv.isAarch64);
> +    description = "Cross-platform Developer GUI for Redis";
> +    homepage = "https://resp.app/";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ cstrahan ];

Let's find it out :smile:
