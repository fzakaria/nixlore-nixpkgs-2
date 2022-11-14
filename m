From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.telescope-live-grep-args-nvim: init at 2022-11-07
Date: Mon, 14 Nov 2022 19:25:46 +0000
Message-ID: <201216.rc1021972304@nixpkgs.nixlore.dev>
In-Reply-To: <201216.rc1021947207@nixpkgs.nixlore.dev>
References: <201216@nixpkgs.nixlore.dev> <201216.rc1021947207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201216#discussion_r1021972304
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -172,7 +172,7 @@
>        nativeBuildInputs = [ nodejs tree-sitter ];
>        postFetch = "pushd $out && tree-sitter generate && popd";
>        rev = "c2fbf21bd3aa45495fe13247e040ad5815250032";
> -      hash = "sha256-JOCS72Ux1FMzf6kBVO7aqHNwJ0s3xkhzIFFV9GjJVOs=";
> +      hash = "sha256-0Nqfg/SiBNj6VrL3npm7LFsujR2dVKg+SNIjDtjToN4=";

Strange I was able to run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` with no issues. I'll rever these hashes.
