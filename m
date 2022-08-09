From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qalculate-qt: init at 4.2.0
Date: Tue, 09 Aug 2022 21:34:42 +0000
Message-ID: <185606.rc941823247@nixpkgs.nixlore.dev>
In-Reply-To: <185606.patch.eeefb876afbc@nixpkgs.nixlore.dev>
References: <185606@nixpkgs.nixlore.dev> <185606.patch.eeefb876afbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185606#discussion_r941823247
X-GitHub-Login: romildo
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

Maybe the platform can be more general, like `unix` or `linux`.
