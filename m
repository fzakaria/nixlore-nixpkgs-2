From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: add wait_before_entry
Date: Thu, 28 Apr 2022 15:33:49 +0000
Message-ID: <170636.c1112354458@nixpkgs.nixlore.dev>
In-Reply-To: <170636@nixpkgs.nixlore.dev>
References: <170636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170636#issuecomment-1112354458
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the same functionality but with a different, more explicit interface would be better and simpler:

```py

@polling_condition
def foo():
	...

foo.wait()
with foo:
	...
```
