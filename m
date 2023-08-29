From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: 0.8.2 -> 0.8.3
Date: Tue, 29 Aug 2023 16:08:19 +0000
Message-ID: <252142.rc1309061243@nixpkgs.nixlore.dev>
In-Reply-To: <252142.rc1308915424@nixpkgs.nixlore.dev>
References: <252142@nixpkgs.nixlore.dev> <252142.rc1308915424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252142#discussion_r1309061243
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -84,9 +84,9 @@ in
> [...]
> -      sha256 = "sha256-IlDWbNWI1yXvPPF3HIqQvo79M2FQCtoX1wRLJrDbd9k=";
> -      cargoSha256 = "sha256-6l4tDBMcOvckTkEO05rman4hHlmVbBt1nCeX5/dETKk=";
> +      version = "0.8.3";
> +      sha256 = "sha256-NxkFj76L+LpCWzOWbnN3zdhw9Q16uzPibDs+C+voM/0=";
> +      cargoSha256 = "sha256-hbBuUjdlw//s6d24dPBu3R/BTJvmOW1B7tSIXNxLXlU=";
>      };
>  
>      garage_0_8 = garage_0_8_2;

Thanks, I just missed since nix-update didn't handle it. I personally don't see the need for a separate version on this minor release, but if others want it I can update the PR.
