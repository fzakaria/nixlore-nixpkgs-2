From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 14 Nov 2023 15:38:40 +0000
Message-ID: <249464.c1810477182@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1810477182
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yaqwsx thank you for trying! Funny. I don't get that wxPython related error.

The kikit executable on this branch can be obtained this way:

```
nix-build -E 'let pkgs = (import ./. {}); in pkgs.kikit'
```

And then look in `result/`

Regarding the version of KiKit, that is just a matter of bumping, I suppose. I'll try doing that.
