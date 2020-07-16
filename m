From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-runtime-ext: init at 3.5.1
Date: Thu, 16 Jul 2020 16:57:00 +0000
Message-ID: <93193.c659541248@nixpkgs.nixlore.dev>
In-Reply-To: <93193@nixpkgs.nixlore.dev>
References: <93193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93193#issuecomment-659541248
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi thanks for the review!

> One thing I am still thinking about is documentation (looking at my old PR again, I see you were the one to suggest that). I guess it would be nice to have some instructions in the manual or wiki (or both?) about how to use OpenCL, install different vulkan drivers and force using a specific driver with icd environment variables. Maybe short tests like `glxinfo`, `clinfo` and `vulkaninfo` also deserve a mention. Anything more?

I was planning to do a PR for the NixOS manual next. I guess each section should have an introduction how to test support (mentioning `clinfo`, `vulkaninfo` and `glxinfo`) and the have subsections for the different vendors. The NixOS manual has an X11 section, but that doesn't seem like the best place to put this information (because Wayland), so maybe some new umbrella section (GPU acceleration?). I guess instructions about VA-API etc. could go there as well.
