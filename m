From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Sat, 20 Aug 2022 22:07:17 +0000
Message-ID: <187588.c1221417058@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1221417058
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, in that case, is there anything else to do here? That is, while I'm glad that this change seems to be directed upstream thus fixing *my* problem, it does leave me wondering whether the whole `kernel.features.ia32Emulation` construct is redundant. I'd guess no (and I think you know for better), which leaves me thinking there *might* exist a reason why the `requiredKernelConfig` was not introduced here in the first place.
