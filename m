From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Thu, 14 Oct 2021 05:57:06 +0000
Message-ID: <122562.rc728656959@nixpkgs.nixlore.dev>
In-Reply-To: <122562.patch.a14f1b0f1915@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.patch.a14f1b0f1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r728656959
X-GitHub-Login: vbgl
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

```suggestion
```

It is `pynput` the package that is broken (see #105156), not this one.
