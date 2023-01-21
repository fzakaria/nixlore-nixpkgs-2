From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant fails to build on NixOS x86_64
Date: Sat, 21 Jan 2023 21:49:06 +0000
Message-ID: <211153.c1399339162@nixpkgs.nixlore.dev>
In-Reply-To: <211153@nixpkgs.nixlore.dev>
References: <211153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211153#issuecomment-1399339162
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Wow, that would explain it. I thought it could somehow be related to the kernel version, but I wasn't expecting an actual kernel bug. The machine where it failed is running Linux 6.0.17 while it worked on 5.15.86.
