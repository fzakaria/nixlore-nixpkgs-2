From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Sun, 21 Mar 2021 16:21:08 +0000
Message-ID: <113093.c803614538@nixpkgs.nixlore.dev>
In-Reply-To: <113093@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#issuecomment-803614538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 packages failed to build:
> * linuxPackages_4_14.mbp2018-bridge-drv
> * linuxPackages_4_19.mbp2018-bridge-drv
> * linuxPackages_4_4.mbp2018-bridge-drv
> * linuxPackages_4_9.mbp2018-bridge-drv

The module most likely needs to be disabled/marked broken for those kernels.
