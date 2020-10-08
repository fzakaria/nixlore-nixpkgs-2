From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: put libexec tools (eg. gpg-preset-passphrase) in PATH
Date: Thu, 08 Oct 2020 14:28:27 +0000
Message-ID: <100031.c705608994@nixpkgs.nixlore.dev>
In-Reply-To: <100031@nixpkgs.nixlore.dev>
References: <100031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100031#issuecomment-705608994
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please add the motivation directly to the commit message? This is really helpful from looking back at things. Maybe also in the comment. Currently it seems un-intuitive to me why anyone should symlink libexec to bin in gnupg (by just reading the expression)
