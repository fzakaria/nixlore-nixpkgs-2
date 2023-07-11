From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 07:11:10 +0000
Message-ID: <242681.rc1259287824@nixpkgs.nixlore.dev>
In-Reply-To: <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1259287824
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      name = "non-blocking-spawn";
> +      hash = "sha256-6iNwzmRZ84zXxWQ8Z9kcPSmFUBMzuWvcTBNw+g/KL40=";
> +    })
> +    (fetchFromGitHub {
> +      owner = "hugopl";
> +      repo = "gio.cr";
> +      rev = "refs/tags/v0.1.0";
> +      name = "gio";

As much as I disagree with the consensus and would favor your way, we do not give sources a `name` in `nixpkgs`.

```suggestion
```
