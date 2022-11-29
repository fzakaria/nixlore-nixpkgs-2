From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.1.2 -> 2.2.0
Date: Tue, 29 Nov 2022 06:03:33 +0000
Message-ID: <203547.c1330129051@nixpkgs.nixlore.dev>
In-Reply-To: <203547@nixpkgs.nixlore.dev>
References: <203547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203547#issuecomment-1330129051
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming that v2.1.2 compiles alright on aarch64-linux?

My assumption is that it doesn't. I can test this too

EDIT: I did test building the current version (tip of current nixpkgs, so v2.1.2) on aarch64-linux, failed with the same error:

```
arch.mk:10: *** Could not determine CPU architecture of aarch64-unknown-linux-gnu. Try hacking around in arch.mk. Stop.
```

I'm expecting the build of VCV of simply not supporting aarch64.
