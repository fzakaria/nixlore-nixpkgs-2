From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Sat, 30 Apr 2022 04:24:26 +0000
Message-ID: <170856.c1113912611@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1113912611
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe https://github.com/NixOS/nixpkgs/issues/169443 also related? Although unsure why `nouveau.modeset=0` fixes the issues for me. Maybe something changed with the priority that modesetting has, and `nouveau` or in your case `amdgpu` is overriding the intel modesetting driver, causing the issues. Just a guess
