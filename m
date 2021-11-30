From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickemu: 2.2.7 -> 3.11 (WfW)
Date: Tue, 30 Nov 2021 21:22:27 +0000
Message-ID: <147948.rc759669958@nixpkgs.nixlore.dev>
In-Reply-To: <147948.rc759463986@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev> <147948.rc759463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948#discussion_r759669958
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -2,6 +2,7 @@
>  , fetchFromGitHub
>  , stdenv
>  , makeWrapper
> +, edk2

As per my comment regarding additional changes, the package is a requirement of quickemu since commit aeb2a64 (https://github.com/quickemu-project/quickemu/commit/aeb2a64720fd3bfdbb0553a3b3b1249c462b06d9).

In regards of use, I am not sure if you are referring to runtime usage by quickemu or the nix expression. This is my first attempt to update a nix expression.

My first draft of this PR had the edk2 listed within 'runtimePaths' but ofborg complained about it being an unknown string.

Finding documentation on 'runtimePaths' via Google turned out to be fruitless, apologies if this created additional work to review.
