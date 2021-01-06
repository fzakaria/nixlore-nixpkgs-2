From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.donjayamanne.githistory: init at 0.6.14
Date: Wed, 06 Jan 2021 15:10:40 +0000
Message-ID: <108584.rc552699536@nixpkgs.nixlore.dev>
In-Reply-To: <108584.rc552687585@nixpkgs.nixlore.dev>
References: <108584@nixpkgs.nixlore.dev> <108584.rc552687585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108584#discussion_r552699536
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -95,6 +95,23 @@ let
> [...]
> +          maintainers = [ maintainers.superherointj ];
> +        };
> +        mktplcRef = {
> +          name = "githistory";
> +          publisher = "donjayamanne";
> +          sha256 = "11x116hzqnhgbryp2kqpki1z5mlnwxb0ly9r1513m5vgbisrsn0i";
> +          version = "0.6.14";
> +        };

Added "meta" first because of alphabetical order. For automation routines this is desirable. It won't change order on automated update.
