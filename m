From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Fri, 15 Oct 2021 13:19:18 +0000
Message-ID: <122562.rc729811920@nixpkgs.nixlore.dev>
In-Reply-To: <122562.rc728656959@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.rc728656959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r729811920
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flitter/default.nix b/pkgs/tools/misc/flitter/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fgaz ];
> +    homepage = "https://github.com/alexozer/flitter";
> +    platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

The logs were missing so I assumed it was this package. I removed the `broken`.
