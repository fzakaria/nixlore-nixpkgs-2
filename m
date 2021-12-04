From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 12:10:12 +0000
Message-ID: <147658.c986017282@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-986017282
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if it is the _nix way_ there still should be an option to be able to not have an entirely nix-only neovim config.

I completely agree and that's exactly why I'm saying it should be guarded by an opt-in flag and considered an unsupported way of doing this (i.e. it can break in the future, but we'll do our best to ensure it doesn't).
