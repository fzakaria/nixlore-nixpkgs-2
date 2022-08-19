From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Games Launcher Cannot see other installed protons, nor use proton
Date: Fri, 19 Aug 2022 05:15:10 +0000
Message-ID: <171077.c1220261317@nixpkgs.nixlore.dev>
In-Reply-To: <171077@nixpkgs.nixlore.dev>
References: <171077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171077#issuecomment-1220261317
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have [a branch](https://github.com/aidalgol/nixpkgs/tree/heroic-fhs) with a FHS user-env wrapper for the heroic launcher currently on `master`, but tar crashes when run by the DXVKInstaller.
```console
(17:11:52) ERROR:   [DXVKInstaller]:   Extraction of vkd3d failed with: Error: Command failed: tar -I zstd -xvf /home/aidan/.config/heroic/tools/vkd3d/vkd3d-proton-2.6.tar.zst -C /home/aidan/.config/heroic/tools/vkd3d
*** stack smashing detected ***: terminated
tar: Child died with signal 6
tar: Error is not recoverable: exiting now
```

~I'm wondering if switching from the AppImage to the tarball release would make any difference.~

EDIT: Never mind, that error happens even when run outside the FHS env.
