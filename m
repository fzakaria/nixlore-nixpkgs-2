From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glfw: 3.3.6 -> 3.3.7
Date: Mon, 11 Apr 2022 23:00:33 +0000
Message-ID: <167779.c1095671883@nixpkgs.nixlore.dev>
In-Reply-To: <167779@nixpkgs.nixlore.dev>
References: <167779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167779#issuecomment-1095671883
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`luxcorerender` and `python310Packages.bpycv` are already broken on `master`. `glfw-wayland` was broken because the patch that it included was merged in the last release: https://github.com/glfw/glfw/pull/1711#issuecomment-993300843. I removed the patch 271564e and tested some packages (`blender` and `djv`), and they seem to work fine.

So this PR should be ready to merge once the eval tests pass.
