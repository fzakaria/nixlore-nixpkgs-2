From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Wed, 10 Feb 2021 20:15:31 +0000
Message-ID: <94049.c776996476@nixpkgs.nixlore.dev>
In-Reply-To: <94049@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#issuecomment-776996476
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have any new thoughts on how to handle these upgrades? I [packaged](https://github.com/acowley/dotfiles/blob/master/nix/tint/default.nix) the `tint` shader compiler, but it needed newer `spirv-tools`. I'd be happy to PR `tint` to nixpkgs, but I don't want to break `glslang` dependents.
