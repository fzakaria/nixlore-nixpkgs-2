From: "ivmai" <ivmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.6 -> 8.2.2
Date: Sat, 17 Sep 2022 20:33:10 +0000
Message-ID: <189020.c1250136443@nixpkgs.nixlore.dev>
In-Reply-To: <189020@nixpkgs.nixlore.dev>
References: <189020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189020#issuecomment-1250136443
X-GitHub-Login: ivmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing a test failure on `x86_64-darwin`:
> 
> ```
> ./test-driver: line 112: 45816 Bus error: 10           "$@" >> "$log_file" 2>&1
> FAIL: gctest
> ```
> 
> (not yet had time to investigate further)

Got it. How often? Possible to get the stack trace ?
