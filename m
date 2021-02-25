From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Thu, 25 Feb 2021 20:56:17 +0000
Message-ID: <111802.c786197450@nixpkgs.nixlore.dev>
In-Reply-To: <111802@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#issuecomment-786197450
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I've tested and pushed a minimal code variant that, if the path doesn't exists, it still accepts it if any of the path components (instead of just the last) are symlinks.

If you would prefer just a warning over this, let me know and I can do that up too.
