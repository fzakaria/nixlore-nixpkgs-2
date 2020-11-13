From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umount fails for davfs
Date: Fri, 13 Nov 2020 11:44:02 +0000
Message-ID: <103683.c726719566@nixpkgs.nixlore.dev>
In-Reply-To: <103683@nixpkgs.nixlore.dev>
References: <103683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103683#issuecomment-726719566
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - fba4c99 will now only work on NixOS. Could we patch this to just pick `umount` from `$PATH`?

This should point to a suid wrapper on all distros.
