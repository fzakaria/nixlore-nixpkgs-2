From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Tue, 15 Jun 2021 22:54:38 +0000
Message-ID: <116181.rc652206116@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc650608829@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc650608829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652206116
X-GitHub-Login: ju1m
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

None that I can see here: https://alexschroeder.ch/cgit/mastodon-archive/tree/ . Would likely require to run a mastodon server or some sort of mocking.
