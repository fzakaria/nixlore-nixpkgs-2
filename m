From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Wed, 12 May 2021 16:15:32 +0000
Message-ID: <122665.c839910878@nixpkgs.nixlore.dev>
In-Reply-To: <122665@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#issuecomment-839910878
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, May 12, 2021 at 08:01:41AM -0700, jnetod wrote:
>I've tried set an environment variable without success.
>
>I don't know how cmake gets LLVM_INSTALL_PREFIX but terralang expects llvm and clang to be in the same place - not true for nixpkgs.
>
>Check how seylerius do it: https://github.com/terralang/terra/blob/b924f9d043f93ad2cbf2506d2fe0f71ad75cd9cb/default.nix#L35-L38
>
>I could substituteInPlace too; cleaner than my patch solution.

substituteInPlace would be ideal, less patches the better.
