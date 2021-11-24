From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 24 Nov 2021 12:47:13 +0000
Message-ID: <144253.c977846458@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-977846458
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting random errors from the test suite:
```
  MemoryError: Insufficient memory! MP2 memory usage 0 MB (currently available -1 MB)
  -------------------- >> begin captured stdout << ---------------------
  output file: /dev/null
  
  --------------------- >> end captured stdout << ----------------------
  
  ----------------------------------------------------------------------
  Ran 1820 tests in 2249.433s
  
  FAILED (SKIP=4, errors=2)
```
Note, that I ran this on a machine that had over 100 GB of free RAM!
