From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{unstable,staging}: 7.2 -> 7.4,vkd3d: 1.2 -> 1.3
Date: Fri, 18 Mar 2022 06:31:19 +0000
Message-ID: <164621.c1072072561@nixpkgs.nixlore.dev>
In-Reply-To: <164621@nixpkgs.nixlore.dev>
References: <164621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164621#issuecomment-1072072561
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging package builds are failing with this error:

```
Applying /build/wine-7.4/patches/api-ms-win-Stub_DLLs/0009-ext-ms-win-xaml-pal-l1-1-0-Add-dll-and-add-stub-for-.patch
patching configure.ac
1 out of 1 hunk FAILED -- saving rejects to file configure.ac.rej
[PATCH] ERR: Textual patch did not apply, aborting.
ERROR: Failed to apply patch, aborting!
```

I have tried looking more into it, but since this is my first day compiling wine or looking at its nixpkgs derivations, I am not able to make much sense on how to proceed on this. `nixpkgs-review` is still running, so I will let it finish before trying any further.
