From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Sat, 05 Nov 2022 05:43:42 +0000
Message-ID: <195927.rc1014579374@nixpkgs.nixlore.dev>
In-Reply-To: <195927.rc1010878759@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev> <195927.rc1010878759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#discussion_r1014579374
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

https://github.com/NixOS/nixpkgs/blob/f0adf4fcae2aecdd6ade53cb5d4b94d3b7446efd/pkgs/applications/editors/vim/plugins/generated.nix#L3433-L3442

Here's an example of what I mean. Fixing this indentation bug is out of scope.
