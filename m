From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11_beta: 450.66 -> 440.66.14
Date: Fri, 11 Sep 2020 14:57:02 +0000
Message-ID: <96057.c691145146@nixpkgs.nixlore.dev>
In-Reply-To: <96057@nixpkgs.nixlore.dev>
References: <96057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96057#issuecomment-691145146
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably better to include it as `vulkan_beta` or something similar, if I'm not mistaken, I believe `beta` just refers to the short-lived branch for nvidia while the vulkan beta can be considered another branch.

Keep in mind you'll probably need to update the module `nvidia.nix` to include something like `nvidiaVulkan` that references `nvidia_x11.vulkan_beta`.
