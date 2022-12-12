From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: fix loading libudev
Date: Mon, 12 Dec 2022 21:30:18 +0000
Message-ID: <205839.c1347359564@nixpkgs.nixlore.dev>
In-Reply-To: <205839@nixpkgs.nixlore.dev>
References: <205839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205839#issuecomment-1347359564
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev is the systemd package though?

all-package.snix
```
  udev = systemd; # TODO: change to systemdMinimal
```

also confirmed by the rebuild count
