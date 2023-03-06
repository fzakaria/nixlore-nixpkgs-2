From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Mon, 06 Mar 2023 16:41:49 +0000
Message-ID: <218265.c1456490093@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1456490093
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of keeping things moving I went ahead and merged. AFAIU there are still a 4 things left as TODOs for future PRs however:
- [ ] `libstdc++.so.6` issues ([link](https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1456134843))
- [ ] try `autoAddOpenGLRunpathHook` in nccl ([link](https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125446456))
- [ ] lexicographic sorting of arch's is not future proof ([link](https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125236419))
- [ ] more arch list sorting ([link](https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125190199))

Thanks @SomeoneSerge !
