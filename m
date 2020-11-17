From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vscode-json-languageserver: init at 1.3.1
Date: Tue, 17 Nov 2020 13:43:21 +0000
Message-ID: <104042.rc525163650@nixpkgs.nixlore.dev>
In-Reply-To: <104042.patch.366159c6f514@nixpkgs.nixlore.dev>
References: <104042@nixpkgs.nixlore.dev> <104042.patch.366159c6f514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104042#discussion_r525163650
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -76678,112 +76417,6 @@ in
>      bypassCache = true;
>      reconstructLock = true;
>    };
> -  hsd = nodeEnv.buildNodePackage {

When a conflict occurs in `node-packages.nix`, you'll need to re-run `generate.sh` again. Otherwise, recent changes made in the `master` branch would be deleted wholesale.
