From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qalculate-qt: init at 4.2.0
Date: Tue, 06 Sep 2022 23:48:42 +0000
Message-ID: <185606.rc964262297@nixpkgs.nixlore.dev>
In-Reply-To: <185606.rc941823247@nixpkgs.nixlore.dev>
References: <185606@nixpkgs.nixlore.dev> <185606.rc941823247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185606#discussion_r964262297
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/qalculate-qt/default.nix b/pkgs/applications/science/math/qalculate-qt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "The ultimate desktop calculator";
> +    homepage = "http://qalculate.github.io";
> +    maintainers = with maintainers; [ _4825764518 ];
> +    license = licenses.gpl2Plus;
> +    platforms = [ "x86_64-linux" ];

Doesn't seem like it. It fails to build on aarch64-linux for me and ofborg. So let's go back to `x86_64-linux` and get this merged.
