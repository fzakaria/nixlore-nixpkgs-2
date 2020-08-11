From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-plantuml-filter: init at 0.1.2
Date: Tue, 11 Aug 2020 06:16:16 +0000
Message-ID: <95143.c671750853@nixpkgs.nixlore.dev>
In-Reply-To: <95143@nixpkgs.nixlore.dev>
References: <95143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95143#issuecomment-671750853
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this with:

```
pandoc -V geometry:margin=1in 'test.md' -o 'test.pdf' --filter pandoc-plantuml
```

It creates a directory called `plantuml-images`.

Note that `plantuml` has to be in the PATH to use this, but that's an expected thing since you need both `pandoc` and `plantuml` to use this filter.

I'm not sure how to represent "peer" dependencies in Nix.
