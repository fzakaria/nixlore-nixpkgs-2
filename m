From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: don't set EDITOR to store path
Date: Mon, 13 May 2024 13:17:52 +0000
Message-ID: <245454.c2107557843@nixpkgs.nixlore.dev>
In-Reply-To: <245454@nixpkgs.nixlore.dev>
References: <245454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245454#issuecomment-2107557843
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, https://github.com/NixOS/nixpkgs/pull/311157 proposes another way to fix this issue by using `/run/current-system/sw/bin/emacseditor`.
