From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.8.0 -> 8.8.1
Date: Mon, 31 Oct 2022 00:07:44 +0000
Message-ID: <198701.c1296387495@nixpkgs.nixlore.dev>
In-Reply-To: <198701@nixpkgs.nixlore.dev>
References: <198701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198701#issuecomment-1296387495
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the entry in `all-packages.nix` to:
```
nncp = darwin.apple_sdk_11_0.callPackage ../tools/misc/nncp { };
```
fixes the darwin build.
