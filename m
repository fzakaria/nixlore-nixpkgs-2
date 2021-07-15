From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwise: init at 0.42
Date: Thu, 15 Jul 2021 21:55:55 +0000
Message-ID: <130299.rc670831056@nixpkgs.nixlore.dev>
In-Reply-To: <130299.patch.ab25d5fc78c1@nixpkgs.nixlore.dev>
References: <130299@nixpkgs.nixlore.dev> <130299.patch.ab25d5fc78c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130299#discussion_r670831056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bitwise/default.nix b/pkgs/tools/misc/bitwise/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {
> +    description = "Terminal based bitwise calculator in curses";
> +    homepage = "https://github.com/mellowcandle/bitwise";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.whonore ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
