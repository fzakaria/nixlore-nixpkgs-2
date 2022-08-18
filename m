From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Thu, 18 Aug 2022 21:41:42 +0000
Message-ID: <178002.rc949626353@nixpkgs.nixlore.dev>
In-Reply-To: <178002.rc948423333@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.rc948423333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r949626353
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorSha256 = "sha256-PrslSjWkiLJiHnJFuIz2+RU7S446ahcf31nQ6GYfAhU=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

While I do not do cross-compilation myself, I trust the commenter in the link above requesting the fix for cross-compilation in another PR, who is a code owner of the Go compiler, and thus I ask the same when reviewing PRs.
