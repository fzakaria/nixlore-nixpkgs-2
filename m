From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fls: init at 2022-10-25
Date: Sat, 10 Feb 2024 10:40:55 +0000
Message-ID: <222870.rc1485052440@nixpkgs.nixlore.dev>
In-Reply-To: <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
References: <222870@nixpkgs.nixlore.dev> <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222870#discussion_r1485052440
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fls/default.nix b/pkgs/tools/misc/fls/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      fls and lsd are both great ls-like Rust programs, but they're
> +      slower than the system ls and about 10x the code size. Plus you
> +      can't actually replace your ls with one of them, because some
> +      software relies on parsing the output of ls. But even as a user
> +      experience improvement, I think other projects tell the wrong
> +      story; modern software does not need to be larger or slower.
> +    '';
> +    changelog = "https://github.com/saethlin/fls/commits/master";

```suggestion
```
