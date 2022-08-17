From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:26:11 +0000
Message-ID: <186834.c1218008567@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#issuecomment-1218008567
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apparently it was originally there because the stable branch was an explicit other option.

NVIDIA, had many names for its branches: long/short-lived, LTS/stable, now it's "Production"/"New Feature".

> I propose reverting my changes to the stable alias and instead introduce a latest package that acts as the "New Feature Branch" version of the driver, leaving stable as just an alias.

I prefer that we only have "vulkan-dev" and "latest", and then anything else is just the branch number (515, 510, 495) instead of names -- this is what TkG has used in his installer for ages: https://github.com/Frogging-Family/nvidia-all/blob/f56d6244c24022cfa8b018822c47e274c90dbeac/PKGBUILD#L51
