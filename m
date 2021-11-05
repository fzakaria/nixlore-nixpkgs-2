From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: build reproducibly
Date: Fri, 05 Nov 2021 15:48:40 +0000
Message-ID: <142942.c962006672@nixpkgs.nixlore.dev>
In-Reply-To: <142942@nixpkgs.nixlore.dev>
References: <142942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142942#issuecomment-962006672
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on 2 different computers
`nix-hash --type sha256 $(chase result)`
```
2d9666ba847ebadcb758ef59ab5e8e11f5cc2ad0422f139384b3e4cdf3a1b03d
2d9666ba847ebadcb758ef59ab5e8e11f5cc2ad0422f139384b3e4cdf3a1b03d
```
