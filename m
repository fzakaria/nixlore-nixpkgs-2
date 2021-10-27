From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Wed, 27 Oct 2021 18:52:14 +0000
Message-ID: <143160.rc737755895@nixpkgs.nixlore.dev>
In-Reply-To: <143160.patch.5b3e4e540843@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.patch.5b3e4e540843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r737755895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +  nativeBuildInputs =
> +    [ pkg-config
> +      makeWrapper
> +      wrapGAppsHook
> +    ];
> +
> +  buildInputs =
> +    [ cairo

```suggestion
  buildInputs = [
    cairo
```
and please format the rest.
