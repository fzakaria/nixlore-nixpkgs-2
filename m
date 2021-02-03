From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1 the intended way
Date: Wed, 03 Feb 2021 09:33:06 +0000
Message-ID: <111689.r582165142@nixpkgs.nixlore.dev>
In-Reply-To: <111689@nixpkgs.nixlore.dev>
References: <111689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111689#pullrequestreview-582165142
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch!

Result of `nixpkgs-review pr 111689` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- idrisPackages.glfw

  2 packages failed to build:

- forge
- io

  14 packages built:

- MIDIVisualizer
- blender
- ccextractor
- embree
- embree2
- glfw (glfw3)
- glslviewer
- goxel
- luxcorerender
- taisei
- tev
- tracy
- vcv-rack
- vlang

The failing builds are due to unrelated errors. Tested Blender, which works as expected.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
