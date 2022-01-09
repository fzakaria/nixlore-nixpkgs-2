From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `machinectl pull-tar` doesn't work anymore
Date: Sun, 09 Jan 2022 11:58:16 +0000
Message-ID: <108158.c1008283870@nixpkgs.nixlore.dev>
In-Reply-To: <108158@nixpkgs.nixlore.dev>
References: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158#issuecomment-1008283870
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As said in https://github.com/systemd/systemd/issues/21397#issuecomment-971714862, https://github.com/systemd/systemd/commit/c40d82abf7b23803aa7394a7a7e24c40c32af851 should have fixed this.

Unfortunately, it was never backported to any 249.x stable release, but can you check if https://github.com/NixOS/nixpkgs/pull/150491 fixes it for you?
