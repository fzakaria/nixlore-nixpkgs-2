From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 09:18:16 +0000
Message-ID: <132286.c890483078@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890483078
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I have mounted the squashfs from the ISO and it is indeed wrong:

```
-r--r--r-- 1 root root 71 Jan  1  1970 share/alsa/firmware/usx2yloader/us122.prepad
-r--r--r-- 1 root root 71 Jan  1  1970 share/alsa/firmware/usx2yloader/us224.prepad
-r--r--r-- 1 root root 71 Jan  1  1970 share/alsa/firmware/usx2yloader/us428.prepad
```
