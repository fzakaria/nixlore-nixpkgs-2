From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us does not scale window properly (sway)
Date: Thu, 23 Mar 2023 19:01:38 +0000
Message-ID: <176218.c1481741923@nixpkgs.nixlore.dev>
In-Reply-To: <176218@nixpkgs.nixlore.dev>
References: <176218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176218#issuecomment-1481741923
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't repro, perhaps it's because you have a HIDPI display. in any case its/it was likely a upstream issue because both of these use QT

```
$ nixos-version
23.05.20230319.60c1d71 (Stoat)
$ sway --version
sway version 1.9-dev
```
