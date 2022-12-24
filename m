From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sat, 24 Dec 2022 22:46:24 +0000
Message-ID: <207534.rc1056879519@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1056879519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    libxmlxx
> +    libyamlcpp
> +    lttng-ust
> +    mesa
> +    nettle
> +    pcre
> +    pcre2
> +    python39Packages.pillow

```suggestion
    python3Packages.pillow
```
