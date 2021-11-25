From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Thu, 25 Nov 2021 17:05:18 +0000
Message-ID: <135024.c979364006@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-979364006
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not familiar with the steam sandboxes, but does Vulkan work on your host system? I.e.
Does `vulkaninfo` (from `vulkan-tools`) show your nvidia GPU?
And I assume there is an nvidia icd json in `/run/opengl-driver/share/vulkan/icd.d/` that references some nvidia .so library in `/nix/store`?
