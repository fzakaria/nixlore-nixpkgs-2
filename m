From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitscope tools don't seem to work
Date: Fri, 28 Jul 2023 08:32:22 +0000
Message-ID: <245730.c1655273515@nixpkgs.nixlore.dev>
In-Reply-To: <245730@nixpkgs.nixlore.dev>
References: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730#issuecomment-1655273515
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's so weird, I also can use other paths, but not `/etc/nixos` (the path where I checked out my https://github.com/pbek/nixcfg) nor any sub-paths of that path.

Then I'll get e.g. a:

    bwrap: Can't chdir to /etc/nixos: No such file or directory
