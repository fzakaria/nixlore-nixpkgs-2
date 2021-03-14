From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Sun, 14 Mar 2021 09:57:06 +0000
Message-ID: <114745.c798879298@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-798879298
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange: the creation of .device and activation of the brltty-device@ unit are done by the same rule, not sure how only one would fail.

What does this outputs?
```
systemctl list-dependencies --reverse dev-ttyUSB0.device
```
also, this could be useful:
```
systemctl list-dependencies brltty-device@dev-ttyUSB0
```
