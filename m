From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium doesn't work
Date: Tue, 03 Oct 2023 20:35:48 +0000
Message-ID: <258836.c1745685669@nixpkgs.nixlore.dev>
In-Reply-To: <258836@nixpkgs.nixlore.dev>
References: <258836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258836#issuecomment-1745685669
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try deleting the vscodium folder and trying again

I don't think this works, if you run `codium --verbose` it will complain about linking failure, with the most relevant line below:

```
[151946:1003/105146.180005:WARNING:angle_platform_impl.cc(48)] ProgramGL.cpp:989 (checkLinkStatus): Program link or binary loading failed with no info log.
```

Running `codium --disable-gpu` will work, but without graphic acceleration rendering might be more CPU intensive.
