From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Sat, 16 Jan 2021 17:30:31 +0000
Message-ID: <104712.r569954033@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#pullrequestreview-569954033
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly looks good to me, may just need some documentation, so people know how to use it.

Maybe a  `doc/misc/pen-testing/wordlists.md` which shows some usage:
```
(security-wordlists.withLists (lists: with lists; [ nmap wfuzz seclists ]))
```
