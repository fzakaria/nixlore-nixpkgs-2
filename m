From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fixup build after vulkan update
Date: Tue, 29 Aug 2023 06:29:40 +0000
Message-ID: <251908.c1696846378@nixpkgs.nixlore.dev>
In-Reply-To: <251908@nixpkgs.nixlore.dev>
References: <251908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251908#issuecomment-1696846378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not up to resolving that
```
       > patching file lib/ivis_opengl/gfx_api_vk.cpp
       > Hunk #2 succeeded at 527 (offset -28 lines).
       > Hunk #3 succeeded at 1546 (offset -220 lines).
       > Hunk #4 succeeded at 1610 with fuzz 1 (offset -220 lines).
       > Hunk #5 succeeded at 1743 (offset -229 lines).
       > Hunk #6 FAILED at 2026.
       > Hunk #7 FAILED at 2245.
       > Hunk #8 FAILED at 2362.
       > 3 out of 8 hunks FAILED -- saving rejects to file lib/ivis_opengl/gfx_api_vk.cpp.rej
       For full logs, run 'nix log /nix/store/v4qikgp2cznrlrsg242agq1wrgzh3zcx-warzone2100-4.3.5.drv'.
```
