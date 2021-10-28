From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: build reproducibly
Date: Thu, 28 Oct 2021 22:33:31 +0000
Message-ID: <142942.r792484753@nixpkgs.nixlore.dev>
In-Reply-To: <142942@nixpkgs.nixlore.dev>
References: <142942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142942#pullrequestreview-792484753
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested build of 983693affad7570cbbd209f4387f80e4ce54431d on two different `x86_64-linux` machines. Looks OK, they generate the same checksum:

```
$ nix-hash --type sha256 /nix/store/x7sdjffz26yzjvn0hmzzmx90gj005j95-perl-5.34.0
9d45b7dbffa2db532e80a361184f546f3caaa3081a4ba9639f6c08368333d4f3
```
