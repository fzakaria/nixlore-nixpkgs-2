From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Fri, 16 Jun 2023 21:37:33 +0000
Message-ID: <237626.c1595342209@nixpkgs.nixlore.dev>
In-Reply-To: <237626@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#issuecomment-1595342209
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that Etcher displays a blank screen whatever the version of Electron is on my machine. @Jared-Prime does this happen on your side?

I get the same blank screen and I see the following output in the console:
```console
DRI driver not from this Mesa build ('23.0.3' vs '23.1.1')
failed to bind extensions
```

I assume that's because I'm on NixOS 23.05, though.
