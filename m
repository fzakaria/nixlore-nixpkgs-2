From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amdgpu-pro: fix build
Date: Fri, 28 Jan 2022 17:22:36 +0000
Message-ID: <157076.c1024439885@nixpkgs.nixlore.dev>
In-Reply-To: <157076@nixpkgs.nixlore.dev>
References: <157076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157076#issuecomment-1024439885
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, what was the build failure? I'd like to find out when it was introduced.

I believe after kernel 4.4, they removed the drm headers from the kernel and refactored it into `libdrm`
