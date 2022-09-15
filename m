From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: store dist (wheel/sdist) in dist output
Date: Thu, 15 Sep 2022 22:30:06 +0000
Message-ID: <190487.c1248701600@nixpkgs.nixlore.dev>
In-Reply-To: <190487@nixpkgs.nixlore.dev>
References: <190487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190487#issuecomment-1248701600
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still see the same `cvise` build failure on `staging` and on `python-updates`:

```
$ nix build --no-link -f. cvise
...
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
pythonOutputDistPhase
Executing pythonOutputDistPhase
mv: cannot stat 'dist': No such file or directory
```

Not sure if I'm looking at the wrong branch or the failure is expected.
