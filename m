From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vulkan-sdk: 1.3.236.0 -> 1.3.239.0
Date: Fri, 03 Feb 2023 12:30:29 +0000
Message-ID: <213631.c1415808694@nixpkgs.nixlore.dev>
In-Reply-To: <213631@nixpkgs.nixlore.dev>
References: <213631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213631#issuecomment-1415808694
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vk-bootstrap might be an exception

vulkan-headers became spicy-retrocompatible with Vulkan 1.1, vk-bootstrap was still coding against 1.0 – they solved it in the last version. I'm adding the bump. Thanks for the finding.

I've tested building (x86_64-linux) `rigsofrods` which fails for you in aarch64. Built successfully here.

**EDIT**: Tested building `SDL2_gfx` (x86_64-linux) also looks nice, will try it in aarch64 now.
