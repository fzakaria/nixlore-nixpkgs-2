From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Sun, 14 Nov 2021 13:14:37 +0000
Message-ID: <145458.c968288905@nixpkgs.nixlore.dev>
In-Reply-To: <145458@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#issuecomment-968288905
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does. ZFS 2.1.1 is not compatible with Linux 5.15.

```
Linux-Maximum: 5.14
```

https://github.com/openzfs/zfs/blob/zfs-2.1.1/META#L9
