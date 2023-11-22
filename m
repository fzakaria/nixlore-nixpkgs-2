From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift package error
Date: Wed, 22 Nov 2023 17:02:18 +0000
Message-ID: <243681.c1823154592@nixpkgs.nixlore.dev>
In-Reply-To: <243681@nixpkgs.nixlore.dev>
References: <243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243681#issuecomment-1823154592
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@godalming123 Can you please re-open the issue since this is problem is not unique to you? 
 
What @ink-splatters did is no different than what I tried. If you try to build even the most basic package, you will get the `ar` error.

Running

```
nix shell nixpkgs/23.11-pre#swift nixpkgs/23.11-pre#swiftPackages.swiftpm
mkdir tmp-pkg && cd tmp-pkg/
swift package init
swift build
```

Results in:
```
error: toolchain is invalid: could not find ar
```
