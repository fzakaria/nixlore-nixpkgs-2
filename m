From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Start automatically after system login option not working
Date: Sun, 16 Apr 2023 03:55:26 +0000
Message-ID: <225674.c1510036893@nixpkgs.nixlore.dev>
In-Reply-To: <225674@nixpkgs.nixlore.dev>
References: <225674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225674#issuecomment-1510036893
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I am having trouble finding how to set it to auto launch after login in my desktop.
Can any one tell me what option to use in `configuration.nix`?

- I tried to build a systemd service, but that didn't work, nor made much sense for a desktop application anyway.
- I tried to use a simple bash script and just add `&` at the end, that didn't work.

I think it has something to do with starting the program as the user I am logged in as, instead of starting it as the root or system service.

Is there a simple nixpkgs option where I can simply add a package to a list in the config and that tells the system to auto start that package's binary?

If you can just give me a link to a page that points me in the right direction, I would be very grateful.
