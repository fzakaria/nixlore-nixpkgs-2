From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Wed, 08 Mar 2023 21:41:15 +0000
Message-ID: <217846.rc1130054188@nixpkgs.nixlore.dev>
In-Reply-To: <217846.rc1127255960@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.rc1127255960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1130054188
X-GitHub-Login: 06kellyjac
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

Very true but I would need to also change the update script which I really don't want to do ATM

If you do I'd be happy to add the change
