From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 12:28:59 +0000
Message-ID: <208752.rc1064134616@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064133779@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064133779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064134616
X-GitHub-Login: totoroot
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

No, it isn't. According to a recent review by @fabaff, this is preferred going forward, as it leads to cleaner Git diffs, so it is apparent at first glance, which dependencies were added/removed on package updates.
