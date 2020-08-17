From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Mon, 17 Aug 2020 08:18:56 +0000
Message-ID: <95225.r468182613@nixpkgs.nixlore.dev>
In-Reply-To: <95225@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#pullrequestreview-468182613
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 95225` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- mangohud

When I try to run something with it I get a bunch of
```
MANGOHUD: Failed to open 64bit libnvidia-ml.so.1: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
MANGOHUD: Failed to open 64bit libXNVCtrl.so.0: libXNVCtrl.so.0: cannot open shared object file: No such file or directory
```
though and it doesn't work :/
