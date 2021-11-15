From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Mon, 15 Nov 2021 23:28:50 +0000
Message-ID: <146157.rc749758708@nixpkgs.nixlore.dev>
In-Reply-To: <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev> <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#discussion_r749758708
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mani/default.nix b/pkgs/development/tools/mani/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      when you are working with microservices, multi-project systems, many
> +      libraries or just a bunch of repositories and want a central place for
> +      pulling all repositories and running commands over them.
> +    '';
> +    homepage = "https://manicli.com/";
> +    changelog = "https://github.com/alajmo/mani/releases/tag/v${version}";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
```
Set by buildGoModule
