From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-05-22 -> 2021-05-26
Date: Fri, 28 May 2021 17:19:39 +0000
Message-ID: <124761.r671505788@nixpkgs.nixlore.dev>
In-Reply-To: <124761@nixpkgs.nixlore.dev>
References: <124761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124761#pullrequestreview-671505788
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124761#issuecomment-850558788)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124761]$ ./results/exploitdb/bin/searchsploit 
  Usage: searchsploit [options] term1 [term2] ... [termN]

==========
 Examples 
==========
  searchsploit afd windows local
  searchsploit -t oracle windows
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
