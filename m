From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.03] firefox: 80.0 -> 81.0, firefox-bin: 79.0 -> 81.0, firefox-esr: 78.2.0esr -> 78.3.0esr
Date: Fri, 25 Sep 2020 14:52:11 +0000
Message-ID: <98650.c698975343@nixpkgs.nixlore.dev>
In-Reply-To: <98650@nixpkgs.nixlore.dev>
References: <98650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98650#issuecomment-698975343
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `firefox` on this PR I get:
```
 0:08.69(B ERROR: Requested 'nss >= 3.56' but version of NSS is 3.55.0(B
 0:08.73(B *** Fix above errors and then restart with\(B
 0:08.73(B                "./mach build"(B
 0:08.73(B make: *** [client.mk:115: configure] Error 1(B
```
