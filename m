From: "urioTV" <urioTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: not sure how to set capabilities since it uses bubblewrap
Date: Wed, 12 Jun 2024 20:44:25 +0000
Message-ID: <208936.c2163867901@nixpkgs.nixlore.dev>
In-Reply-To: <208936@nixpkgs.nixlore.dev>
References: <208936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208936#issuecomment-2163867901
X-GitHub-Login: urioTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add my logs for context.

`pressure-vessel-wrap[127378]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[127378]: W: Found more than one possible libdrm data directory from provider
wine: using kernel write watches, use_kernel_writewatch 1.
fsync: up and running.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
ATTENTION: default value of option vk_x11_override_min_image_count overridden by environment.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
chdir "/home/urio/.local/share/Steam/steamapps/common/Cyberpunk 2077"
ERROR: ld.so: object '/home/urio/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
failed to inherit capabilities: Operation not permittedUploaded AppInterfaceStats to Steam
Adding process 127844 for gameID 1091500
Removing process 127844 for gameID 1091500`

I think that line is a problem `failed to inherit capabilities: Operation not permittedUploaded AppInterfaceStats to Steam` I'm not a specialist about this topic so if someone wants me to provide more data I will.
