From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneshot: init at 1.0.1
Date: Sat, 11 Jul 2020 09:05:13 +0000
Message-ID: <92792.rc453174696@nixpkgs.nixlore.dev>
In-Reply-To: <92792.patch.68a15c260a1d@nixpkgs.nixlore.dev>
References: <92792@nixpkgs.nixlore.dev> <92792.patch.68a15c260a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92792#discussion_r453174696
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oneshot/default.nix b/pkgs/tools/networking/oneshot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A first-come-first-serve single-fire HTTP server";
> +    homepage = https://github.com/raphaelreyna/oneshot;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edibopp ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.all;
```

Or is there a good reason to believe that this won't build on macOS?
