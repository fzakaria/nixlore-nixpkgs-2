From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Fri, 24 Jul 2020 20:22:31 +0000
Message-ID: <93654.c663718302@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-663718302
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is true, and I do agree.
Maybe include it as an option?
Something like:
```
jellyfin = {
  enable_backups = true;
   }
```
If set to true then tar.gz up the dir and place it somewhere.
Where I'm not certain.

Could model it off a similar option in gitea.

But really it seems like folks are going to either need to read the release notes at some point or be aware of breaking changes. There's only so much we can do I think.

Unless we can have some way to detect they're upgrading to 10.6.0 and backup their data dir + dump a message to stdout for them.
