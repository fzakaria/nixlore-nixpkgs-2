From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv-bubblewrap: handle roaming CIFS filesystems mounted in a root subdir
Date: Sun, 28 May 2023 02:06:55 +0000
Message-ID: <189160.c1565799047@nixpkgs.nixlore.dev>
In-Reply-To: <189160@nixpkgs.nixlore.dev>
References: <189160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189160#issuecomment-1565799047
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is really annoying. I can't run Steam on my laptop because my NAS is powered off and the laptop has an NFS automount for the NAS. :man_facepalming: 

```
❯ steam
bwrap: Can't bind mount /oldroot/mnt on /newroot/mnt: Unable to apply mount flags: remount "/newroot/mnt/nas": No such device
```
