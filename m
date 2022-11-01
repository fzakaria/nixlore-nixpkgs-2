From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Tue, 01 Nov 2022 20:39:42 +0000
Message-ID: <195927.rc1010878759@nixpkgs.nixlore.dev>
In-Reply-To: <195927.patch.641d8af34ff3@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev> <195927.patch.641d8af34ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#discussion_r1010878759
X-GitHub-Login: SuperSandro2000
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

```suggestion
    src = fetchgit {
      url = "https://git.sr.ht/~soywod/himalaya-vim";
      rev = "747ff2a6055839cb5b403b540883515af37b7117";
      sha256 = "sha256-0WP9JoKN/A5bmnRjQJnquk3mRC7NEflUAdqki7+zqBU=";
    };
```
