From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: Get rid of Python 2 dependency
Date: Mon, 02 Nov 2020 15:45:27 +0000
Message-ID: <102472.r521749659@nixpkgs.nixlore.dev>
In-Reply-To: <102472@nixpkgs.nixlore.dev>
References: <102472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102472#pullrequestreview-521749659
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested on Ubuntu 20.04 LTS on WSL2, launched `vim` and `vimacs`, did some edit. Confirmed that `vim_configurable` does not depend on Python 2 by nix-tree.

Reviewed-by: omasanori <omasanori@users.noreply.github.com>
