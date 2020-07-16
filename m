From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for AMD GPUs
Date: Thu, 16 Jul 2020 20:02:37 +0000
Message-ID: <93290.r450174909@nixpkgs.nixlore.dev>
In-Reply-To: <93290@nixpkgs.nixlore.dev>
References: <93290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93290#pullrequestreview-450174909
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Is it worth mentioning how to use `rocm-runtime-ext` without installing it system-wide? Especially since the documentation describes how to use the OpenCL driver without installing it system-wide, we may as well say how to enable image support that way, too.
