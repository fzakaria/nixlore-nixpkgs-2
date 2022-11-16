From: "jaybosamiya" <jaybosamiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure in installing `texlive.combined.scheme-full` on M1 Mac due to "manman5"
Date: Wed, 16 Nov 2022 21:31:46 +0000
Message-ID: <201415.c1317693532@nixpkgs.nixlore.dev>
In-Reply-To: <201415@nixpkgs.nixlore.dev>
References: <201415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201415#issuecomment-1317693532
X-GitHub-Login: jaybosamiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, of note, installing an older version of `texlive-combined-full` works fine:

```
nix-env -iA texlive.combined.scheme-full -f https://github.com/NixOS/nixpkgs/archive/d1c3fea7ecbed758168787fe4e4a3157e52bc808.tar.gz
```
(from https://lazamar.co.uk/nix-versions/?package=texlive-combined-full&version=2021.20211227&fullName=texlive-combined-full-2021.20211227&keyName=texlive.combined.scheme-full&revision=d1c3fea7ecbed758168787fe4e4a3157e52bc808&channel=nixpkgs-unstable#instructions)

so this appears to be a regression of some sort.
