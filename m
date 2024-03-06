From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Wed, 06 Mar 2024 21:03:32 +0000
Message-ID: <219169.r1920813098@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#pullrequestreview-1920813098
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran nixpkgs-review and sucessfully used both x86_64 and aarch64 to extract an example squashfs I found somewhere on my disk.
For me the diffoscope tests are broken on master on x86_64 even without this patch.

---

Result of `nixpkgs-review pr 219169` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  10 packages built:

- binwalk (python311Packages.binwalk)
- binwalk.dist (python311Packages.binwalk.dist)
- python310Packages.binwalk
- python310Packages.binwalk-full
- python310Packages.binwalk-full.dist
- python310Packages.binwalk.dist
- python311Packages.binwalk-full
- python311Packages.binwalk-full.dist
- sasquatch
- sasquatch-v4be

Result of `nixpkgs-review pr 219169` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- binwalk (python311Packages.binwalk)
- binwalk.dist (python311Packages.binwalk.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- python310Packages.binwalk
- python310Packages.binwalk-full
- python310Packages.binwalk-full.dist
- python310Packages.binwalk.dist
- python311Packages.binwalk-full
- python311Packages.binwalk-full.dist
- sasquatch
- sasquatch-v4be

Reviewed-by: tnias <tnias@users.noreply.github.com>
