From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Tue, 07 Mar 2023 01:46:41 +0000
Message-ID: <217846.rc1127255960@nixpkgs.nixlore.dev>
In-Reply-To: <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1127255960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -1,16 +1,16 @@
> [...]
> +    repo = "p7zip";
> +    rev = "v${finalAttrs.version}";
>      sha256 = {
> -      free = "sha256-DrBuf2VPdcprHI6pMSmL7psm2ofOrUf0Oj0qwMjXzkk=";
> -      unfree = "sha256-19F4hPV0nKVuFZNbOcXrcA1uW6Y3HQolaHVIYXGmh18=";
> +      free = "sha256-4byb9bb3FxV9e3NnKHOwCBd8jumyzGr/SUYy6AoaY1Y=";
> +      unfree = "sha256-SO1XtqGFnaXLIvGitZyJGra4O6cAbO2aiiCMfhlFpNA=";
>      }.${if enableUnfree then "unfree" else "free"};

This could be made simpler if only an if else.
