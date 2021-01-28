From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] [20.09] Staging next
Date: Thu, 28 Jan 2021 17:26:01 +0000
Message-ID: <111020.c769246526@nixpkgs.nixlore.dev>
In-Reply-To: <111020@nixpkgs.nixlore.dev>
References: <111020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-769246526
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Awesome!

I have one problem so far:

```
building the system configuration...
error: Linux v5.10.11 is not yet supported by zfsonlinux v0.8.6.
Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.
```

This is weird, because I'm not even using ZFS in my configuration. Setting `boot.zfs.enableUnstable` doesn't work to go past this. I've commented out the check and am currently building my system configuration. Will report back whether I see any issues.
