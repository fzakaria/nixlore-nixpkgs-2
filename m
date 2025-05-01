From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Thu, 01 May 2025 02:33:16 +0000
Message-ID: <252310.rc2069780964@nixpkgs.nixlore.dev>
In-Reply-To: <252310.patch.35e7a1b6beb0@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev> <252310.patch.35e7a1b6beb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#discussion_r2069780964
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -45,14 +45,10 @@
>      "stackprotector"
>      "strictoverflow"
>    ] ++ lib.optional (with stdenvNoCC;
> -    # Musl-based platforms will keep "pie", other platforms will not.
> -    # If you change this, make sure to update section `{#sec-hardening-in-nixpkgs}`

I can't help but notice that this is not updated in this PR. Will it be updated somewhere else?
