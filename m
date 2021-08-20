From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: re-order VK_ICD files
Date: Fri, 20 Aug 2021 19:40:54 +0000
Message-ID: <130984.c902915331@nixpkgs.nixlore.dev>
In-Reply-To: <130984@nixpkgs.nixlore.dev>
References: <130984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130984#issuecomment-902915331
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably check in `/run/opengl-drivers/` first, as that will likely contain nvidia drivers as well, the existing ICD files that get mounted at `/usr/share/vulkan/` are coming from the mesa package, which wouldn't include them
