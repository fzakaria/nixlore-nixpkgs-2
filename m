From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 13:38:16 +0000
Message-ID: <222437.rc1144826906@nixpkgs.nixlore.dev>
In-Reply-To: <222437.rc1144826633@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.rc1144826633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1144826906
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  # the build script tries to get the revision using git
> +  # which overwrites the environment variable set below
> +  postPatch = ''
> +    rm cli/build.rs
> +  '';
> +
> +  # git reivision used for `--version`

```suggestion
  # git revision used for `--version`
```
