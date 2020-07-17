From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for AMD GPUs
Date: Fri, 17 Jul 2020 06:31:35 +0000
Message-ID: <93290.c659892217@nixpkgs.nixlore.dev>
In-Reply-To: <93290@nixpkgs.nixlore.dev>
References: <93290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93290#issuecomment-659892217
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. Is it worth mentioning how to use `rocm-runtime-ext` without installing it system-wide? Especially since the documentation describes how to use the OpenCL driver without installing it system-wide, we may as well say how to enable image support that way, too.

Great idea. It's also nice for testing. I patched `rocm-runtime` so that the environment variable is used before the OpenGL driver path, so that it's possible to test updates even if the extension package is installed globally.
