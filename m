From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use fetchFromGitHub when possible
Date: Tue, 11 May 2021 15:17:59 +0000
Message-ID: <122582.c838664518@nixpkgs.nixlore.dev>
In-Reply-To: <122582@nixpkgs.nixlore.dev>
References: <122582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122582#issuecomment-838664518
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.mainProgram` for 
- programs that have the unstable-YYYY-MM-DD naming scheme
- and programs that are called differently from their binaries, e.g. `neovim`, with it's `nvim`
