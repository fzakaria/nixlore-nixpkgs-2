From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add 6 vscode extensions
Date: Sat, 22 Apr 2023 16:36:36 +0000
Message-ID: <227581.rc1174436316@nixpkgs.nixlore.dev>
In-Reply-To: <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev> <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581#discussion_r1174436316
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3227,6 +3324,24 @@ let
> [...]
> +        mktplcRef = {
> +          publisher = "yzhang";
> +          name = "dictionary-completion";
> +          version = "1.2.2";
> +          sha256 = "sha256-dpJcJARRKzRNHfXs/qknud8OQ8xIyeaVnt/EcDq0k4E=";
> +        };
> +        meta = {
> +          description = "Word Completion";

Consistency
