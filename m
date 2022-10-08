From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Sat, 08 Oct 2022 06:57:49 +0000
Message-ID: <185825.rc990601753@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc990370303@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc990370303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r990601753
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    version = "unstable-2022-08-09";
> +    src = fetchsvn {
> +      url = "https://svn.code.sf.net/p/fteqw/code/trunk";
> +      rev = "6303";
> +      sha256 = "sha256-tSTFX59iVUvndPRdREayKpkQ+YCYKCMQe2PXZfnTgPQ=";
> +    };
> +    makeFlags = [
> +      "PKGCONFIG=pkg-config"

I'll update the PKGCONFIG variable, but I can't test on other platforms to ensure it works elsewhere. The codebase should portably work on Windows and macOS, but I have neither to test on.
