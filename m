From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Thu, 13 Mar 2025 00:51:21 +0000
Message-ID: <170460.c2719464861@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#issuecomment-2719464861
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is quite old, here are some updated numbers. The difference is even starker now. That said, I don't think we can/should change the existing default.

zfs 2.3 on unstable
```
➜ nix path-info -Sh ./result
/nix/store/knlzb5i3vv3nnazrx6w96f02br2kn9yl-zfs-user-2.3.0       566.8 MiB
```

with this patch
```
/nix/store/8jmh16ysyss4j3mip4ak09035nrgxazc-zfs-user-2.3.0       349.2 MiB
```
