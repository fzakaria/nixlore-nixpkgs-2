From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 19 Sep 2021 09:01:45 +0000
Message-ID: <126289.c922440130@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-922440130
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed the effect of this merge, physlock didn't get updated and now breaks because the `user` option no longer exists: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/physlock.nix#L132
```error: The option `security.wrappers.physlock.user' does not exist. Definition values:
       - In `/nix/store/c2chs5a98zdw8fg9vidcwadf3vsvmwj4-source/nixos/modules/services/security/physlock.nix': "root"```
