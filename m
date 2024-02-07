From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 17:00:12 +0000
Message-ID: <258392.c1932487656@nixpkgs.nixlore.dev>
In-Reply-To: <258392@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#issuecomment-1932487656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to just fetch the eigen version that they pinned, instead of relying on a patched version of our source. At some point someone should try and use as many system dependencies as possible.

- https://git.alpinelinux.org/aports/tree/testing/onnxruntime?h=master
  - system.patch
- https://gitlab.archlinux.org/archlinux/packaging/packages/onnxruntime
  - onnxruntime-system-dnnl.patch
  - onnxruntime-system-flatbuffers.patch
