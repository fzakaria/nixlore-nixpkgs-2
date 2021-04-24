From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Sat, 24 Apr 2021 20:16:28 +0000
Message-ID: <120018.rc619704677@nixpkgs.nixlore.dev>
In-Reply-To: <120018.rc617167629@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.rc617167629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r619704677
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -21,8 +21,8 @@ stdenv.mkDerivation {
>      runHook preInstall
>      install -Dt $out/bin yadm
>      install -Dt $out/share/man/man1 yadm.1
> -    install -D completion/yadm.zsh_completion $out/share/zsh/site-functions/_yadm
> -    install -D completion/yadm.bash_completion $out/share/bash-completion/completions/yadm.bash
> +    install -D completion/zsh/_yadm $out/share/zsh/site-functions/_yadm
> +    install -D completion/bash/yadm $out/share/bash-completion/completions/yadm.bash

Thanks, using this too now.
