From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy390: mark as broken
Date: Fri, 01 Apr 2022 10:20:57 +0000
Message-ID: <166323.c1085722300@nixpkgs.nixlore.dev>
In-Reply-To: <166323@nixpkgs.nixlore.dev>
References: <166323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166323#issuecomment-1085722300
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also #166410. An eventual patch would simply be like [replacing](https://github.com/torvalds/linux/commit/359745d78351c6f5442435f81549f0207ece28aa) `PDE_DATA()` with `pde_data()`.
