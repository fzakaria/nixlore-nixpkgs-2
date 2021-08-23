From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 21:43:10 +0000
Message-ID: <135345.c904154131@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-904154131
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak are you sure you're getting a segfault? I can compile ghc, but it gets killed (most likely due to missing signing)

```
$ ghc 
Killed: 9
```

I quickly assumed this meant segfault, but only now I realise that SIGSEGV is signal 11, so you are right. It was not a segfault, the process was killed.
