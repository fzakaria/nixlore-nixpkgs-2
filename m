From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: Device select Vulkan layer appears to be missing
Date: Thu, 24 Mar 2022 20:28:47 +0000
Message-ID: <165616.c1078205061@nixpkgs.nixlore.dev>
In-Reply-To: <165616@nixpkgs.nixlore.dev>
References: <165616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165616#issuecomment-1078205061
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`undefined symbol: wl_proxy_marshal_flags` might be caused by impurities, IIRC. vulkaninfo from `nix-shell -p vulkan-tools.out --run vulkaninfo` might not be compatible with Mesa from `/nix/store/s88zdqxzw3x3ppxrz1n8b2qpaniz36v4-mesa-21.3.7-drivers`. Is it possible that your user Nixpkgs channel is outdated?

I noticed such issues when I performed a Wayland update: https://github.com/NixOS/nixpkgs/pull/148588
