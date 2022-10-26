From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: backport symbol GPLification fix from 5.19 so NixOS installer can build
Date: Wed, 26 Oct 2022 18:27:36 +0000
Message-ID: <192668.c1292435262@nixpkgs.nixlore.dev>
In-Reply-To: <192668@nixpkgs.nixlore.dev>
References: <192668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192668#issuecomment-1292435262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have 6.0 now — do we still need this?

Unfortunately `linux-kernels.nix` still sets `linux_default = packages.linux_5_15`, so that's what the installer uses.
