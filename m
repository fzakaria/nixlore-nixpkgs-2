From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add 6 vscode extensions
Date: Sat, 22 Apr 2023 16:36:16 +0000
Message-ID: <227581.rc1174436296@nixpkgs.nixlore.dev>
In-Reply-To: <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev> <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581#discussion_r1174436296
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1248,6 +1306,24 @@ let
> [...]
> +        mktplcRef = {
> +          publisher = "funkyremi";
> +          name = "vscode-google-translate";
> +          version = "1.4.13";
> +          sha256 = "sha256-9Vo6lwqD1eE3zY0Gi9ME/6lPwmwuJ3Iq9StHPvncnM4=";
> +        };
> +        meta = {
> +          description   = "Translate text right in your code";

Consistency in description
