From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 0.4.0 -> 0.5.1
Date: Mon, 25 Oct 2021 19:27:29 +0000
Message-ID: <142867.rc735896309@nixpkgs.nixlore.dev>
In-Reply-To: <142867.patch.aa224e0f414a@nixpkgs.nixlore.dev>
References: <142867@nixpkgs.nixlore.dev> <142867.patch.aa224e0f414a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142867#discussion_r735896309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -1,33 +1,29 @@
> [...]
> -, stdenv
>  , rustPlatform
>  , fetchFromGitHub
> -, openssl
> -, pkg-config
> -, installShellFiles
> +, stdenv
>  , enableCompletions ? stdenv.hostPlatform == stdenv.buildPlatform

This could be build when cross compiling when using buildPackages.
