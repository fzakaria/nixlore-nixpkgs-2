From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 18:27:43 +0000
Message-ID: <146831.c974869048@nixpkgs.nixlore.dev>
In-Reply-To: <146831@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#issuecomment-974869048
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test on macOS since it is failing with:

```
2021-11-21 00:29:20.482 mame[64434:1657403] ../../../../../3rdparty/bgfx/src/glcontext_nsgl.mm (209): BGFX 0x00000002: Failed to initialize pixel format.
Abort trap: 6
```

However, I highly suspect this issue is caused by my VM (there is no 3D acceleration on it) and it should work fine on real hardware.

So I think this PR is ready to review. Rebased it.

CC @r-burns.
