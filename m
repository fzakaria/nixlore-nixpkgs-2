From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.usernamehw.errorlens: init at 3.2.4
Date: Tue, 23 Feb 2021 22:17:21 +0000
Message-ID: <114149.rc581430007@nixpkgs.nixlore.dev>
In-Reply-To: <114149.patch.ed3475b4deb2@nixpkgs.nixlore.dev>
References: <114149@nixpkgs.nixlore.dev> <114149.patch.ed3475b4deb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114149#discussion_r581430007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -727,6 +727,18 @@ let
> [...]
> +        mktplcRef = {
> +          name = "errorlens";
> +          publisher = "usernamehw";
> +          version = "3.2.4";
> +          sha256 = "0caxmf6v0s5kgp6cp3j1kk7slhspjv5kzhn4sq3miyl5jkrn95kx";
> +        };
> +        meta = {
> +          license = lib.licenses.unfree;

```suggestion
          license = lib.licenses.mit;
```

See https://github.com/usernamehw/vscode-error-lens/blob/master/package.json#L7
