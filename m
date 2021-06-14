From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Mon, 14 Jun 2021 01:39:48 +0000
Message-ID: <116181.rc650608829@nixpkgs.nixlore.dev>
In-Reply-To: <116181@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r650608829
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/mastodon-archive/default.nix b/pkgs/applications/backup/mastodon-archive/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, buildPythonApplication
> +, html2text
> +, mastodonpy
> +, progress
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "mastodon-archive";

is there any tests for this?
