From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix qt5 selection, cleanup
Date: Fri, 06 Aug 2021 08:05:52 +0000
Message-ID: <132860.r724093525@nixpkgs.nixlore.dev>
In-Reply-To: <132860@nixpkgs.nixlore.dev>
References: <132860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132860#pullrequestreview-724093525
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, thanks. It seems like the Qt packaging workflow changed recently:
- https://nixos.org/manual/nixpkgs/unstable/#adding-an-application-to-nixpkgs
- df2b0589ae1edf6806db6e470a08d0c87eed0979

so if we want to do it by the book we'll have to add it to `pkgs/top-level/qt5-packages.nix`.

Reviewed-by: primeos <primeos@users.noreply.github.com>
