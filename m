From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update in 23.11 broke mono font
Date: Sun, 17 Sep 2023 20:34:11 +0000
Message-ID: <255492.c1722562633@nixpkgs.nixlore.dev>
In-Reply-To: <255492@nixpkgs.nixlore.dev>
References: <255492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255492#issuecomment-1722562633
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StillerHarpo I am not sure you got the right commit

using your flake
```
nixos-rebuild build-vm --flake .#broken
./result/bin/run-nixos-vm
```

![image](https://github.com/NixOS/nixpkgs/assets/12160/fec8ddb1-a0b7-4ff0-ac83-737336690128)
