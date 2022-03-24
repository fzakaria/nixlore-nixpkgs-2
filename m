From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: Device select Vulkan layer appears to be missing
Date: Thu, 24 Mar 2022 20:50:43 +0000
Message-ID: <165616.c1078264514@nixpkgs.nixlore.dev>
In-Reply-To: <165616@nixpkgs.nixlore.dev>
References: <165616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165616#issuecomment-1078264514
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really familiar with vulkaninfo output but https://termbin.com/bsio LGTM:
```
VkPhysicalDeviceDriverProperties:
---------------------------------
	driverID           = DRIVER_ID_MESA_RADV
	driverName         = radv
	driverInfo         = Mesa 21.3.7
	conformanceVersion = 1.2.3.0
```

Anyway, this isn't a Mesa packaging issue as Vulkan is working (at least I'm not aware of any issues).
I have no idea if it works with Steam games as I'm neither packaging nor using Steam (currently).

> Not really sure why nix-shell -p is so different.

Your user channel is likely outdated (`nix-channel --list`, `nix-channel --update`, etc.).

Anyway, that's about all I can help with.
PS (for next time): This might be something to post on Discourse first (or via chat): https://nixos.org/community/index.html
