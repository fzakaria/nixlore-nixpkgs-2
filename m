From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype for Linux: autostart doesn't work
Date: Mon, 06 Sep 2021 12:17:51 +0000
Message-ID: <136779.c913603716@nixpkgs.nixlore.dev>
In-Reply-To: <136779@nixpkgs.nixlore.dev>
References: <136779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136779#issuecomment-913603716
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know how to make workarounds, all my life is one big workaround.

Though I still believe that it's good when something what is intended to work works.

One possible solution would be to add a flag for bitchy packages which would make Nix to create symlinks in `/usr/bin` which these apps expect to have.
