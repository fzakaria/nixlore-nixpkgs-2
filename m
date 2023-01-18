From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk: Failed to CreateInstance in ICD 0. Skipping ICD.
Date: Wed, 18 Jan 2023 16:01:29 +0000
Message-ID: <211408.c1387309669@nixpkgs.nixlore.dev>
In-Reply-To: <211408@nixpkgs.nixlore.dev>
References: <211408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211408#issuecomment-1387309669
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Seems like the bug that amdvlk doesn’t recognize the gfx10.3 iGPU. There’s an upstream report here that says it will be fixed in the next release (which shouldn’t be far away): https://github.com/GPUOpen-Drivers/AMDVLK/issues/310
