From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Sun, 13 Mar 2022 22:38:48 +0000
Message-ID: <160115.rc825514235@nixpkgs.nixlore.dev>
In-Reply-To: <160115.rc825317817@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.rc825317817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r825514235
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update.py b/pkgs/applications/editors/jetbrains/update.py
> @@ -0,0 +1,97 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p python310 python310.pkgs.packaging python310.pkgs.requests python310.pkgs.xmltodict

Sorry I don't normally use python so I'm not 100% sure. I remember reading the docs for something I was using which said it was added in 3.10 which was why I specified that particular version. I had another look and I don't see anything very exotic. I guess we can just fix it if/when it is a problem.
