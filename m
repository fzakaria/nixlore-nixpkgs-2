From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-ultimate - aarch64-linux
Date: Tue, 06 Jun 2023 10:30:24 +0000
Message-ID: <222947.c1578392048@nixpkgs.nixlore.dev>
In-Reply-To: <222947@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947#issuecomment-1578392048
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @drupol it's not up-to-date yet, I will try to pull the latest changes and backport my changes. 

But the issue still occurs on my end, I can compile ARM64 using a VM, but using real hardware (M1, M1 Pro CPUs) I keep getting a segfault when compiling `jcef.nix`. May be someone with a less exotic CPU could try to see if it compiles or not.
