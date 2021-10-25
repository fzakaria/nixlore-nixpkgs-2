From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 12:28:52 +0000
Message-ID: <142850.rc735549382@nixpkgs.nixlore.dev>
In-Reply-To: <142850@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735549382
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/completions-hook.sh b/pkgs/development/tools/build-managers/scala-cli/completions-hook.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env bash
> +
> +function install_completions(){
> +  # hack to ensure the completion function looks right
> +  # as $0 is used to generate the compdef directive

I believe this is done on purpose (to allow completions for e.g. locally installed versions of scala-cli), so I think we'll need to keep it.
