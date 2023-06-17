From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.brandonkirbyson.solarized-palenight: init at 1.0.1
Date: Sat, 17 Jun 2023 13:17:00 +0000
Message-ID: <237981.rc1233060886@nixpkgs.nixlore.dev>
In-Reply-To: <237981.patch.22037c90b041@nixpkgs.nixlore.dev>
References: <237981@nixpkgs.nixlore.dev> <237981.patch.22037c90b041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237981#discussion_r1233060886
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -587,6 +587,18 @@ let
> [...]
> +        mktplcRef = {
> +          name = "solarized-palenight";
> +          publisher = "BrandonKirbyson";
> +          version = "1.0.1";
> +          sha256 = "sha256-vVbaHSaBX6QzpnYMQlpPsJU1TQYJEBe8jq95muzwN0o=";
> +        };
> +        meta = {
> +          license = lib.licenses.mit;

Missing `description`, `downloadPage`, `homepage`, `maintainers` attributes.
