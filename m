From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't assert for hardened malloc, use scudo instead
Date: Sun, 30 Jan 2022 19:03:34 +0000
Message-ID: <157430.c1025207976@nixpkgs.nixlore.dev>
In-Reply-To: <157430@nixpkgs.nixlore.dev>
References: <157430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157430#issuecomment-1025207976
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's your problem but `nixosTests.hardened` is currently failing for me with

```
Test "nix-daemon cannot be used by all users" failed with error: "command `su -l alice -c 'nix ping-store'` failed (exit code 1)"
```

at least we can now see that failure though.
