From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Tue, 12 Sep 2023 18:41:45 +0000
Message-ID: <254788.rc1323425979@nixpkgs.nixlore.dev>
In-Reply-To: <254788.patch.495afc107139@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev> <254788.patch.495afc107139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#discussion_r1323425979
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -1,51 +1,109 @@
> [...]
> +  x86_64-darwin-version = "0.19.0";
> +  x86_64-darwin-sha256 = "85f9ea8db43b89082957f77821b3c7cdc48bb371b6f55f95158efc4c64fc9edc";
> +
> +  x86_64-linux-version = "0.19.0";
> +  x86_64-linux-sha256 = "8c6584533d487e6480b3e7c36a2525260d50893796ff555067db933c749a257b";
> +
> +  aarch64-darwin-version = "0.19.0";
> +  aarch64-darwin-sha256 = "85f9ea8db43b89082957f77821b3c7cdc48bb371b6f55f95158efc4c64fc9edc";

I think those should be structured in an attrset, if possible.
