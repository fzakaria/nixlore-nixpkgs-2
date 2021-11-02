From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Tue, 02 Nov 2021 23:20:41 +0000
Message-ID: <144134.c958390719@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-958390719
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok didn't know that it was starting packages even with `-u` in which case adding `--clean` to the wrapper should be the default so no need to add clean as an argument. If you want to do some advanced stuff you can just modify the output of `makeNeovimConfig` with your own flags etc.
