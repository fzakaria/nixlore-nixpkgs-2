From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peaclock: init at 0.4.3
Date: Thu, 22 Oct 2020 02:32:29 +0000
Message-ID: <101231.rc509843338@nixpkgs.nixlore.dev>
In-Reply-To: <101231.patch.c84ddc7bf448@nixpkgs.nixlore.dev>
References: <101231@nixpkgs.nixlore.dev> <101231.patch.c84ddc7bf448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101231#discussion_r509843338
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/peaclock/default.nix b/pkgs/applications/misc/peaclock/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "A clock, timer, and stopwatch for the terminal.";
> +    homepage = "https://octobanana.com/software/peaclock";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];

```suggestion
    platforms = platforms.unix;
```
