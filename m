From: "hxr404" <hxr404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Sat, 18 Feb 2023 19:30:52 +0000
Message-ID: <146401.c1435752242@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-1435752242
X-GitHub-Login: hxr404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce this on latest NixOS 22.11 using KDE Plasma (Xorg).
The workaround by @dmadisetti (launching firefox before tb) works for me, but I think this issue should be re-opened nonetheless as the bug isn't really fixed.

<del>At least the latest stable release (22.11) doesn't work so even if this was fixed in unstable (like @helma commented), the fix should be backported, thus another reason to re-open.</del>
**Edit:** Nope definitely wasn't fixed in unstable.
