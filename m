From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Wed, 24 Nov 2021 21:14:22 +0000
Message-ID: <135024.c978223614@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-978223614
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Field report: with this patch applied (in particular https://github.com/NixOS/nixpkgs/pull/135024/commits/98014f032c0e12593f60a2636e5fc99cbadd94ba), Satisfactory doesn't start any more.

It pops up an error Dialog: `Cannot find a compatible Vulkan driver (ICD).`

That's with `Proton-6.16-GE-1`
