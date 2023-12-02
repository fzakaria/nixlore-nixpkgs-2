From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Release_Schedule?=
Date: Sat, 02 Dec 2023 12:02:27 +0000
Message-ID: <258640.c1837131848@nixpkgs.nixlore.dev>
In-Reply-To: <258640@nixpkgs.nixlore.dev>
References: <258640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258640#issuecomment-1837131848
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mastermach50 Change the channel name to `nixos-23.11` and you should be good.

```
nix-channel --add https://channels.nixos.org/nixos-23.11 nixos
nix-channel --update nixos
```

Then the usual update commands
