From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua updater: support in-repo rockspecs
Date: Fri, 20 Aug 2021 22:08:16 +0000
Message-ID: <134336.rc693241359@nixpkgs.nixlore.dev>
In-Reply-To: <134336.patch.e62a0eac8f2c@nixpkgs.nixlore.dev>
References: <134336@nixpkgs.nixlore.dev> <134336.patch.e62a0eac8f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134336#discussion_r693241359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -7,9 +7,10 @@
> [...]
>  
>  {
> -name ? "${attrs.pname}-${attrs.version}"
> +# name ? "${attrs.pname}-${attrs.version}"
> +pname,
>  
> -, version
> +version

```suggestion
, version
```
