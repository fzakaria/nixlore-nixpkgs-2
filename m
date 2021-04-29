From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Thu, 29 Apr 2021 00:18:11 +0000
Message-ID: <120489.c828861424@nixpkgs.nixlore.dev>
In-Reply-To: <120489@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#issuecomment-828861424
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last successful:

```
irb(main):008:0> 3128950784.0 / 1024 / 1024 / 1024
=> 2.9140625
irb(main):009:0> 3128950784.0 / 1000 / 1000 / 1000
=> 3.128950784
```

```
irb(main):002:0> 3128950784.0 / 1024 / 1024 / 1024
=> 2.9140625
irb(main):003:0> 3128950784.0 / 1000 / 1000 / 1000
=> 3.128950784
```

So uh... Odd!

The **reported** disk image size is the same from the changes from this PR.

It might be that the actual file being produced is different.
