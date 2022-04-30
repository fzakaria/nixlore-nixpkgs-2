From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Sat, 30 Apr 2022 05:00:25 +0000
Message-ID: <170856.c1113916128@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1113916128
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, it's probably an issue with the Xorg modesetting driver, given that the same issues appear on both amdgpu and nouveau drivers. Before I was specifically looking for issues with nouveau, but good to know that that's not the complete issue
