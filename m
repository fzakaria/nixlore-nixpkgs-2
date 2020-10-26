From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run appimages containing /bin/sh
Date: Mon, 26 Oct 2020 06:01:36 +0000
Message-ID: <101137.c716324354@nixpkgs.nixlore.dev>
In-Reply-To: <101137@nixpkgs.nixlore.dev>
References: <101137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101137#issuecomment-716324354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm. That should be the case usually:

```
[joerg@turingmachine linux]$ ls -la /bin/sh
lrwxrwxrwx 1 nobody nogroup 80 Jan  1  1970 /bin/sh -> /nix/store/gaxwvwkfnfq63afwz99ja3gf9wpaz7ap-linux-kernel-build-usr-target/bin/sh
```

I don't know what the issue is here.
