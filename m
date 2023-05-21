From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: 0.13.1 -> 0.14.0
Date: Sun, 21 May 2023 13:14:22 +0000
Message-ID: <233057.c1556177545@nixpkgs.nixlore.dev>
In-Reply-To: <233057@nixpkgs.nixlore.dev>
References: <233057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233057#issuecomment-1556177545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233057` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- migraphx

  6 packages failed to build:

- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist

  16 packages built:

- easyocr (python310Packages.easyocr)
- easyocr.dist (python310Packages.easyocr.dist)
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.onnx
- python310Packages.onnx.dist
- python310Packages.onnxconverter-common
- python310Packages.onnxconverter-common.dist
- python310Packages.skl2onnx
- python310Packages.skl2onnx.dist
- python311Packages.onnx
- python311Packages.onnx.dist
- python311Packages.onnxconverter-common
- python311Packages.onnxconverter-common.dist
- python311Packages.skl2onnx
- python311Packages.skl2onnx.dist

The failing onnx build shadows these failing builds.
