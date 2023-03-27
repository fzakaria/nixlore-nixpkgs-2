From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 27 Mar 2023 00:44:58 +0000
Message-ID: <223164.rc1148687339@nixpkgs.nixlore.dev>
In-Reply-To: <223164.rc1148627801@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.rc1148627801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1148687339
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -236,12 +236,13 @@ Run the update script with a GitHub API token that has at least `public_repo` ac
>  
>  ```sh
>  GITHUB_API_TOKEN=my_token ./pkgs/applications/editors/vim/plugins/update.py
> +update

I would prefer it to be the default since the file name is already `update.py`
