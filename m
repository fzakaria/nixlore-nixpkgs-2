From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.tokenizers fails to build, possibly since the last rustc update?
Date: Wed, 05 Aug 2020 09:42:07 +0000
Message-ID: <94682.c669094150@nixpkgs.nixlore.dev>
In-Reply-To: <94682@nixpkgs.nixlore.dev>
References: <94682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94682#issuecomment-669094150
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report (still hoping for Hydra notifications some day)! The linked PR should fix this issue.

I am also working on some other PRs to make transformers work on Linux/AArch64 and Darwin/x86_64.
