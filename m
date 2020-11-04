From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Wed, 04 Nov 2020 16:16:13 +0000
Message-ID: <102306.c721827643@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-721827643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seeing as this largely only builds for darwin, it's going to be on darwin contributors to keep this up-to-date.

This PR is basically darwin only.

> and the current python-unstable workflow doesn't build darwin packages.
> I aren't going to be aware of breakages, and will likely not contribute much either.

I have planned to maintain this at least in the near future. If someone from darwin wants to jump on and help me feel free to raise your voice.

> It seems that this package is also a good test for apple_sdk as it make sure everything is specified properly and can be linked/included.

You are right. It does not test everything possible but it is a good starting point to find low hanging bugs.
