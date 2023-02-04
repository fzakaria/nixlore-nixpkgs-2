From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: don't leak the kernel reference into nvidia-settings
Date: Sat, 04 Feb 2023 10:25:14 +0000
Message-ID: <214364.c1416716698@nixpkgs.nixlore.dev>
In-Reply-To: <214364@nixpkgs.nixlore.dev>
References: <214364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214364#issuecomment-1416716698
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, update on this: I've tried to test this using @lovesegfault's LTO kernel overlay, and it doesn't build, but neither does master, so I'm just going to merge this and if anyone wants to fix it to build with LTO, we can always do it later.
