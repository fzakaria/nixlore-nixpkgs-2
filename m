From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Tue, 26 Jan 2021 18:29:19 +0000
Message-ID: <110663.c767739981@nixpkgs.nixlore.dev>
In-Reply-To: <110663@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#issuecomment-767739981
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to add kak-lsp to the arguments, otherwise it will not be found.
> 
> ```
> error: --- UndefinedVarError ----------------------------------------------------------------------------------------------------------- nix-env
> at: (3:2) in file: /home/sebi/.cache/nixpkgs-review/pr-110663/nixpkgs/pkgs/applications/editors/kakoune/plugins/default.nix
> 
>      2|
>      3| {
>       |  ^
>      4|   inherit parinfer-rust rep kak-lsp;
> 
> undefined variable 'kak-lsp'
> ```

Ofcourse, and sorry, I overlooked that. It now builds fine when referenced with `kakounePlugins.kak-lsp`.

Thanks!
