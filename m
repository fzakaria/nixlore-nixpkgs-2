From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud: glxinfo: not found
Date: Wed, 12 May 2021 02:43:09 +0000
Message-ID: <122656.c839390422@nixpkgs.nixlore.dev>
In-Reply-To: <122656@nixpkgs.nixlore.dev>
References: <122656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122656#issuecomment-839390422
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error does come from MangoHud and should be fixed in the next update: https://github.com/NixOS/nixpkgs/pull/122465/files#diff-f987ae9770d7cd02caacd817231e4fa880cd61fa271b901ab053f8aeed1501d5R58.

We weren't previously hardcoding `glxinfo` as a dependency: https://github.com/flightlessmango/MangoHud/blob/v0.6.1/src/vulkan.cpp#L611
