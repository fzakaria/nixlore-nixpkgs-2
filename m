From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vulkan: 1.2.198.0 -> 1.3.211.0
Date: Thu, 28 Apr 2022 07:52:10 +0000
Message-ID: <170366.c1111863974@nixpkgs.nixlore.dev>
In-Reply-To: <170366@nixpkgs.nixlore.dev>
References: <170366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170366#issuecomment-1111863974
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks as though wlroots isn't expecting the vulkan headers and loader to be in different places `cc1: error: /nix/store/mzsb651dndz483j3p3mkdimv6jbipj8a-vulkan-loader-1.3.211.0-dev//nix/store/ricqa5g00rn0rscz2liyiqnhpqgz8kkz-vulkan-headers-1.3.211.0/include: No such file or directory [-Werror=missing-include-dirs]` (note the concatenated paths). This is after adding `vulkan-headers` to buildDepends
