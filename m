From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Mon, 03 Aug 2020 17:13:54 +0000
Message-ID: <94049.c668139043@nixpkgs.nixlore.dev>
In-Reply-To: <94049@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#issuecomment-668139043
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also noticed that the shaderc-dev derivation has bundled the glslang headers, shouldn't they be in a separate derivation?
Also, do we have a requirement for overriding dependencies for glslang and vulkan-validation-layers? When I made this PR I just copied this pattern. But now I'm beginning to wonder if we can just use the same versions everywhere.
