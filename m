From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: document requireFile
Date: Sun, 05 Feb 2023 15:10:45 +0000
Message-ID: <214763.rc1096719022@nixpkgs.nixlore.dev>
In-Reply-To: <214763.patch.2e88127a0d68@nixpkgs.nixlore.dev>
References: <214763@nixpkgs.nixlore.dev> <214763.patch.2e88127a0d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214763#discussion_r1096719022
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -163,3 +163,30 @@ or "hg"), `domain` and `fetchSubmodules`.
> [...]
> +```
> +***
> +Unfortunately, we cannot download file jdk-11.0.10_linux-x64_bin.tar.gz automatically.
> +Please go to https://www.oracle.com/java/technologies/javase-jdk11-downloads.html to download it yourself, and add it to the Nix store
> +using either
> +  nix-store --add-fixed sha256 jdk-11.0.10_linux-x64_bin.tar.gz
> +or
> +  nix-prefetch-url --type sha256 file:///path/to/jdk-11.0.10_linux-x64_bin.tar.gz

didn't know about this possibility so thanks for documenting it. Any reason to present the two possibilities instead of 1 ? nix-prefetch-url is not installed by default I believe either
