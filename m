From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim, neovimUtils, neovim-qt: drop python2 support
Date: Sun, 02 May 2021 14:25:24 +0000
Message-ID: <121339.c830817634@nixpkgs.nixlore.dev>
In-Reply-To: <121339@nixpkgs.nixlore.dev>
References: <121339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121339#issuecomment-830817634
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when `withPython2` is used, add a `lib.warn` or even a `throw` with the appropriate message.
