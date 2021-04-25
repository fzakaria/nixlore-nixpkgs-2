From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Sun, 25 Apr 2021 16:20:22 +0000
Message-ID: <99968.rc619840196@nixpkgs.nixlore.dev>
In-Reply-To: <99968.patch.060d02570254@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.patch.060d02570254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r619840196
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -97,4 +99,64 @@ in
> [...]
> +    passthru = {
> +      inherit executableName;
> +      inherit (unwrapped) pname version; # for home-manager module
> +    };
> +
> +    meta = meta // {
> +      description = ''
> +        Wrapped variant of ${pname} which launches in a FHS compatiable envrionment.

```suggestion
        Wrapped variant of ${pname} which launches in a FHS compatible environment.
```
