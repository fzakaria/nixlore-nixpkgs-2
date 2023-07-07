From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moltenvk: 1.2.3 -> 1.2.4
Date: Fri, 07 Jul 2023 17:49:05 +0000
Message-ID: <242096.c1625743850@nixpkgs.nixlore.dev>
In-Reply-To: <242096@nixpkgs.nixlore.dev>
References: <242096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242096#issuecomment-1625743850
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vulkan-caps-viewer failure is not new. ddnet, libplacebo, and rbdoom-3-bfg appear to be because mesa 23.1 doesn’t build on Darwin. vulkan-tools failed due to a local Xcode issue (the Cube.app demo build is impure). It’s probably not worth building that demo (or the other GUI apps) on Darwin.

x86_64-darwin will be coming in a while. It’s going to build Wine several times, which is not quick.
