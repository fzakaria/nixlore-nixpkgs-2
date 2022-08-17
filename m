From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:37:44 +0000
Message-ID: <186834.c1218022380@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#issuecomment-1218022380
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PedroHLC is there much value in being able to use a specific branch if NVIDIA only supports a subset of them: https://raw.githubusercontent.com/aaronp24/nvidia-versions/master/nvidia-versions.txt
> 
> While the legacy branches have static versions, the `current` branch can change their branch number at any time and people generally expect it to update automatically.

:thinking: I get it, let's do what you proposed (add the latest, revert the changes to the other ones), in another PR I can add the `495`, `510` and `515` as standalone packages, making production/stable/beta point to them instead of being the only source to these packages.
