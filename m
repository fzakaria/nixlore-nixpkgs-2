From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Tue, 18 Jul 2023 19:54:32 +0000
Message-ID: <234672.c1640911377@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1640911377
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think the package names are too generic and should probably have the name "stalwart" in it.

for example:

- stalwart-imap
- stalwart-jmap
- stalwart-smtp

Maybe it would be good to see the opinion of upstream (@mdecimus @stalwartlabs) on this. It's a bit like having a terminal emulator called `terminal-emulator`, which I guess is fine, but it creates ambiguity in my opinion.

edit: it seems like my examples may be the intended names after all:

```
nixpkgs on  add_stalwart [$]
> nix run github:evanrichter/nixpkgs/add_stalwart#imap-server
error: unable to execute '/nix/store/9snv70jsxm9nra7b60plfybvw6z07dpz-imap-server-0.3.0/bin/imap-server': No such file or directory

nixpkgs on  add_stalwart [$]
> fd . /nix/store/9snv70jsxm9nra7b60plfybvw6z07dpz-imap-server-0.3.0/
/nix/store/9snv70jsxm9nra7b60plfybvw6z07dpz-imap-server-0.3.0/bin/
/nix/store/9snv70jsxm9nra7b60plfybvw6z07dpz-imap-server-0.3.0/bin/stalwart-imap
```
