From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ci: init at 0.1.0
Date: Wed, 09 Dec 2020 19:31:02 +0000
Message-ID: <106468.rc539586922@nixpkgs.nixlore.dev>
In-Reply-To: <106468.patch.a42468954dbd@nixpkgs.nixlore.dev>
References: <106468@nixpkgs.nixlore.dev> <106468.patch.a42468954dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106468#discussion_r539586922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-ci/default.nix b/pkgs/development/arduino/arduino-ci/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "CI for Arduino Libraries";
> +    homepage = src.meta.homepage;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ryantm ];
> +    platforms = stdenv.lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
