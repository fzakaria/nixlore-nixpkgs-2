From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: Add vim-addon-nix to show broken build
Date: Sun, 29 May 2022 23:10:12 +0000
Message-ID: <154560.rc884336533@nixpkgs.nixlore.dev>
In-Reply-To: <154560.patch.f667e8d925c1@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev> <154560.patch.f667e8d925c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560#discussion_r884336533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
> @@ -171,4 +171,5 @@ rec {
>      export HOME=$TMPDIR
>      ${nvimWithLuaPackages}/bin/nvim -i NONE --noplugin -es
>    '';
> +

While we are at it. This should also be reverted.
