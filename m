From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.{nvidia_x11, nvidia_x11_legacy470, nvidia_340}: add patches for future kernel support
Date: Sat, 13 May 2023 15:00:04 +0000
Message-ID: <231681.c1546676206@nixpkgs.nixlore.dev>
In-Reply-To: <231681@nixpkgs.nixlore.dev>
References: <231681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231681#issuecomment-1546676206
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be relevant for ZHF: #230712 since it fixes `legacy340` support for all currently supported kernel versions, as well as ensure it doesn't break the `nvidia_x11` driver when linux 6.4 releases.

`nvidia_x11_production` and `nvidia_x11_vulkan_beta` already have fixes from nvidia, so I assume the `nvidia_x11` driver will get a release soon anyway.
