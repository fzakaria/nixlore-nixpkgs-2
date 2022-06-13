From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Mon, 13 Jun 2022 16:58:31 +0000
Message-ID: <148550.c1154162352@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1154162352
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm support will require at least replacing some [hardcoded paths](https://github.com/blender/blender/blob/dfb8c90324c018068f12ca41543c3c311dff6d21/extern/hipew/src/hipew.c#L256), possibly more; I wasn't able to get it working when I tried it a month or two ago (but ROCm has gone from 5.1.0 → 5.1.3 since then, so maybe it will work now). I think a PR for Blender 3.1 would be a better place to discuss it, though.
