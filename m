From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Thu, 20 Jan 2022 21:17:23 +0000
Message-ID: <152474.c1017935590@nixpkgs.nixlore.dev>
In-Reply-To: <152474@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#issuecomment-1017935590
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the update there works for you, rebasing this PR on top of it seems sensible to me. I'm also interested in feedback on using the Vulkan release cycle for glslang, vs. their own. My hope is this way we can (mostly) avoid having multiple glslangs in nixpkgs, and it seems unlikely that Khronos's release quality requirements are less stringent than glslang's own.
