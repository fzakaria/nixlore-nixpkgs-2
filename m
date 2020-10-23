From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimlsp: init at 0.2.4
Date: Fri, 23 Oct 2020 08:09:42 +0000
Message-ID: <99474.rc510709910@nixpkgs.nixlore.dev>
In-Reply-To: <99474.patch.e478d6d1c2cd@nixpkgs.nixlore.dev>
References: <99474@nixpkgs.nixlore.dev> <99474.patch.e478d6d1c2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99474#discussion_r510709910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nimlsp/default.nix b/pkgs/development/tools/misc/nimlsp/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Nim Language Server Protocol - nimlsp implements the Language Server Protocol";
> +    homepage = "https://github.com/PMunch/nimlsp";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.pmunch ];

```suggestion
    maintainers = [ maintainers.nbonfils];
```

This should be your name not upstream.
