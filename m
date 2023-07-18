From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Tue, 18 Jul 2023 17:02:10 +0000
Message-ID: <244107.c1640613499@nixpkgs.nixlore.dev>
In-Reply-To: <244107@nixpkgs.nixlore.dev>
References: <244107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244107#issuecomment-1640613499
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's related to the introduction of the tss2-policy that came with tss4.0. I'm not sure I understand the issue.
It looks like pycparser fails on a macro used in glibc. pycparser is a bit old, but bumping to the last commit doesn't fix the issue.
I'm not sure how to proceed.
