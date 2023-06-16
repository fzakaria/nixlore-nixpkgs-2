From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.9.1 -> 1.9.2
Date: Fri, 16 Jun 2023 09:07:48 +0000
Message-ID: <236915.rc1231991966@nixpkgs.nixlore.dev>
In-Reply-To: <236915.rc1231605190@nixpkgs.nixlore.dev>
References: <236915@nixpkgs.nixlore.dev> <236915.rc1231605190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236915#discussion_r1231991966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -25,7 +25,7 @@ let
>      pname = "${pname}-adapter";
>      inherit version src;
>  
> -    cargoSha256 = "sha256-+hfNkr9cZbOcWdWKUWUqDj9a0PKjKeApFXYZzS1XokE=";
> +    cargoSha256 = "sha256-Qq2igtH1XIB+NAEES6hdNZcMbEmaFN69qIJ+gTYupvQ=";

Why is that written into the FOD? That shouldn't be the case, this seems to be rather poorly designed.
