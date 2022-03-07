From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Mon, 07 Mar 2022 11:23:57 +0000
Message-ID: <162947.rc820613329@nixpkgs.nixlore.dev>
In-Reply-To: <162947.rc820588991@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.rc820588991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r820613329
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, fetchFromGitHub
> +, pkg-config
> +, makeWrapper
> +, go
> +, gcc
> +, gtk3
> +, webkitgtk
> +, nodejs

Again, this is unnecessary as the current version of nodejs should be used by default by wails for the channel you're on.

If you have a project that demands a different version of npm, then you'll need to override npm for that specific project, or upgrade it when changing/upgrading channels.
