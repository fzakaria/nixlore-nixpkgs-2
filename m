From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 18 Oct 2023 20:21:17 +0000
Message-ID: <257733.rc1364489885@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1360642705@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1360642705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1364489885
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      Tachidesk is an independent Tachiyomi compatible software and is not a Fork of Tachiyomi.
> +
> +      Tachidesk-Server is as multi-platform as you can get. Any platform that runs java and/or has a modern browser can run it. This includes Windows, Linux, macOS, chrome OS, etc.
> +    '';
> +    homepage = "https://github.com/Suwayomi/Tachidesk-Server";
> +    license = licenses.mpl20;
> +    platforms = jdk17_headless.meta.platforms;
> +    maintainers = with maintainers; [ ratcornu ];

Done!
