From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.21, xorgxrdp: 0.2.9 -> 0.9.19
Date: Mon, 09 Jan 2023 14:41:03 +0000
Message-ID: <209509.c1375724823@nixpkgs.nixlore.dev>
In-Reply-To: <209509@nixpkgs.nixlore.dev>
References: <209509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209509#issuecomment-1375724823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What desktop manager did you test this with? After applying your patch I only get a black screen after connecting to an xfce session

```
$ wlfreerdp +clipboard /smart-sizing /multimon -grab-keyboard /ipv6 /v:$some-host:3389 /u:$someuser /p:$some-password /cert-ignore  "$@"
```

This is my xrdp configuration: https://github.com/TUM-DSE/doctor-cluster-config/blob/master/modules/xrdp.nix

The same configuration works with the old version. I can see that xrdp also spawns a xfce session with the new module.
I also tried other window manager without success.
