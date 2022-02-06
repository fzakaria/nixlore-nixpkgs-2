From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 16:15:25 +0000
Message-ID: <131891.rc800201321@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800056408@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800056408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800201321
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/generate-darwin-launcher.sh b/pkgs/build-support/setup-hooks/generate-darwin-launcher.sh
> @@ -0,0 +1,90 @@
> [...]
> +    local pattern="$2";
> +
> +    awk -F "=" "/${pattern}/ {print \$2}" "${file}"
> +}
> +
> +# Various icons of different sizes are generated for desktop entries. Here we
> +# use the filesize to select the largest icon (which will presumably have the
> +# largest resolutioœn) for the launcher.

Whops!  removed.
