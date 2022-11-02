From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Wed, 02 Nov 2022 06:21:15 +0000
Message-ID: <195927.rc1011237161@nixpkgs.nixlore.dev>
In-Reply-To: <195927.rc1010878759@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev> <195927.rc1010878759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#discussion_r1011237161
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3488,6 +3488,17 @@ final: prev:
> [...]
> +  himalaya-vim = buildVimPluginFrom2Nix {
> +    pname = "himalaya-vim";
> +    version = "2022-10-10";
> +    src = fetchgit {
> +            url = "https://git.sr.ht/~soywod/himalaya-vim";
> +            rev = "747ff2a6055839cb5b403b540883515af37b7117";
> +            sha256 = "sha256-0WP9JoKN/A5bmnRjQJnquk3mRC7NEflUAdqki7+zqBU=";
> +        };

@SuperSandro2000  This is a "bug" in the indentation of the Python script. You can check out other Vim plugins from SourceHut.
