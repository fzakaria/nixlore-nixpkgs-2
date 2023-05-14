From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sun, 14 May 2023 19:33:57 +0000
Message-ID: <226734.c1546983948@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1546983948
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226734` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- aitrack
- larynx
- larynx-train (python310Packages.larynx-train)
- larynx-train.dist (python310Packages.larynx-train.dist)
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist

[onnxruntime logs gist](https://gist.github.com/nekowinston/41b72a95202bb2e1c2993ab8bcee09d5)

---

Result of `nixpkgs-review pr 226734` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- larynx-train
- larynx-train.dist
- python310Packages.larynx-train
- python310Packages.larynx-train.dist

  2 packages failed to build:

- python310Packages.mmcv
- python310Packages.mmcv.dist

  9 packages built:

- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist

[python310Packages.mmcv gist](https://gist.github.com/nekowinston/5cfc275619be31a1f31c23056a49d351)
