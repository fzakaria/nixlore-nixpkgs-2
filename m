From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 20:40:41 +0000
Message-ID: <100655.c765672447@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765672447
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I discovered that, at least with my nvidia drivers, 32-bit games weren't working (tested with Steins;Gate). This was caused by a missing Vulkan ICD, I added it to the sysroot and now they work. If there's anyone willing to test this with AMD, I'd appreciate a lot. Probably, the same problem will occur.
