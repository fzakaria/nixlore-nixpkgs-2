From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Tue, 26 Jan 2021 16:08:34 +0000
Message-ID: <106759.c767649044@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-767649044
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't test building `glibc` like that. For example:
```
these 6 derivations will be built:
  /nix/store/3j5j5snlqidzvp8xd51g28rdna4ff5kp-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv
  ...
  /nix/store/as1n8v21m351rlrpqf169grxr5aa4gsa-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv
```
