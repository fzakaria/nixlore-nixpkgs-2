From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-runtime-ext: init at 3.5.1
Date: Thu, 16 Jul 2020 16:02:33 +0000
Message-ID: <93193.r449993984@nixpkgs.nixlore.dev>
In-Reply-To: <93193@nixpkgs.nixlore.dev>
References: <93193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93193#pullrequestreview-449993984
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, `clinfo` shows that images are supported for me.

One thing I am still thinking about is documentation (looking at my old PR again, I see you were the one to suggest that). I guess it would be nice to have some instructions in the manual or wiki (or both?) about how to use OpenCL, install different vulkan drivers and force using a specific driver with icd environment variables. Maybe short tests like `glxinfo`, `clinfo` and `vulkaninfo` also deserve a mention. Anything more?

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
