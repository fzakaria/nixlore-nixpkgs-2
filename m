From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 12:34:31 +0000
Message-ID: <208752.rc1064135439@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064133779@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064133779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064135439
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> +, qtdeclarative
> +, qtsvg
> +, qtwayland
> +, qtwebsockets
> +, qtx11extras
> +, qtxmlpatterns
> +, makeWrapper
> +, wrapQtAppsHook

I would prefer the reformatting to be in a separate commit to make the diff of **this** single-commit PR (which could have been as clear as #209434) cleaner. But anyway, I guess I'm okay with that.
