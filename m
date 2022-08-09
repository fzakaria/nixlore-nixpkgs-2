From: "Blisto91" <Blisto91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: vulkan/dxvk doesnt work on runners
Date: Tue, 09 Aug 2022 11:16:09 +0000
Message-ID: <182539.c1209247075@nixpkgs.nixlore.dev>
In-Reply-To: <182539@nixpkgs.nixlore.dev>
References: <182539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182539#issuecomment-1209247075
X-GitHub-Login: Blisto91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `VK_KHR_surface` fails then there is a driver issue. Vulkan wont be able to draw anything to screen without it.
When it occurs in proton issues it's usually a missing 32bit Vulkan library. Tho there can ofc probably be other causes
