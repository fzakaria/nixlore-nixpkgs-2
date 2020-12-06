From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Sun, 06 Dec 2020 02:34:20 +0000
Message-ID: <105796.c739445510@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-739445510
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH at this point after a sync that removed my extensions on all my machines a rollback won't help much.
I'd just take this as a lesson to back up my browser profiles and would be better off if we were all shown
the nix-way of managing extensions with Firefox.

Now, what should this config look like if we were to use nix to manage common extensions like ublock-origin and maybe an obscure one that's not packaged yet and we'll need to provide the urls and hashes?

```
programs = {
  firefox = {
    enable = true;
  };
};
```
