From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Tue, 10 May 2022 05:35:40 +0000
Message-ID: <172150.c1121951269@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1121951269
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Thank you! (Honestly I was afraid of just pulling all packages with pkg-config files onto my machine, but I’m glad to see you weren’t.) This comes down to 85 packages. Closer to the scale I expected, but less than I feared.

I don’t think providing heuristic fixes for upstream problems as a tool for package authors is a smart idea, so I guess I’ll hack together some automation and patch each one of these individually.

What may be a good idea to provide as a tool is a broken-upstream warning when faulty pkg-config files are built, but I’ve no idea if this is worth integrating into Nixpkgs or where to do it. Ideas?
