From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.1.1 -> 8.1.2
Date: Wed, 28 Jun 2023 13:40:26 +0000
Message-ID: <240236.c1611435296@nixpkgs.nixlore.dev>
In-Reply-To: <240236@nixpkgs.nixlore.dev>
References: <240236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240236#issuecomment-1611435296
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin chokes on diffutils for me. It just hangs and that's it.

```
diffutils-x86_64-darwin> PASS: test-btowc2.sh
diffutils-x86_64-darwin> PASS: test-btowc3.sh
diffutils-x86_64-darwin> PASS: test-c-ctype
diffutils-x86_64-darwin> FAIL: test-c-stack.sh
```

Was already noticed in https://github.com/NixOS/nixpkgs/pull/233306#issuecomment-1587258244
