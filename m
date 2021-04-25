From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Sun, 25 Apr 2021 19:00:36 +0000
Message-ID: <99968.rc619860596@nixpkgs.nixlore.dev>
In-Reply-To: <99968.rc619840196@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.rc619840196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r619860596
X-GitHub-Login: jonringer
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

thanks :)
