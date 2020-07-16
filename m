From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses: Make single-version-only GPL explicit
Date: Thu, 16 Jul 2020 08:49:12 +0000
Message-ID: <92348.c659259111@nixpkgs.nixlore.dev>
In-Reply-To: <92348@nixpkgs.nixlore.dev>
References: <92348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92348#issuecomment-659259111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to merge this as is for now, so that we can at least have clear licensing on new packages. We can fix the old ones over time.

**Edit:** There are really to many to check at once:

```ShellSession
$ git grep -P 'license.+gpl3(?!Plus)' | grep -v 'hackage-packages.nix' | grep -v 'xml:' | wc -l
1602
```
