From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.locate.enable = true; throws error in rebuild!
Date: Wed, 04 Oct 2023 14:52:07 +0000
Message-ID: <258984.c1747039758@nixpkgs.nixlore.dev>
In-Reply-To: <258984@nixpkgs.nixlore.dev>
References: <258984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258984#issuecomment-1747039758
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue on `nixos-unstable`. I moved to `nixpkgs-unstable` for now, where the problem is resolved:

```
nixos-rebuild --use-remote-sudo --flake . --override-input nixpkgs github:nixos/nixpkgs/nixpkgs-unstable build
```

I'm not quite sure why it was failing on `nixos-unstable` yet.
