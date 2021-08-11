From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Wed, 11 Aug 2021 09:36:11 +0000
Message-ID: <133414.c896671630@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896671630
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing `"intel"` from `services.xserver.videoDrivers`, and also `pkgs.vaapiIntel` and `pkgs.intel-ocl` from `hardware.opengl.extraPackages`, i could not reproduce the issue.
