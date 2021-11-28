From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 13:52:43 +0000
Message-ID: <147690.rc757900290@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757900290
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,71 @@ rec {
> [...]
> +  concatText = name: files: concatTextFile { inherit name files; };
> +
> +    /*
> +   * Writes a text file to nix store with and mark it as executable.
> +   *
> +   * Example:
> +   * # Writes contents of files to /nix/store/<store path>
> +   * concatdScript "my-file" [ file1 file2 ]

Typo
