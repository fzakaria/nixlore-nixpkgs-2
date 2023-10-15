From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sun, 15 Oct 2023 09:51:31 +0000
Message-ID: <260745.c1763338693@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1763338693
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260745 --extra-nixpkgs-config '{ allowUnfree=true; cudaSupport=true;}'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python310Packages.insightface
- python310Packages.insightface.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- unstructured-api

  7 packages failed to build:

- monado
- obs-studio-plugins.obs-backgroundremoval
- opencomposite-helper
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python311Packages.invisible-watermark
- python311Packages.invisible-watermark.dist

  31 packages built:

- aitrack
- deface
- deface.dist
- livecaptions
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-phonemize
- piper-tts
- python310Packages.fastembed
- python310Packages.fastembed.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime.dist
- python310Packages.piper-phonemize
- python310Packages.piper-phonemize.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
