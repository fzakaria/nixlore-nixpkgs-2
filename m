From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: fix darwin build
Date: Tue, 18 Jul 2023 08:04:25 +0000
Message-ID: <242966.c1639719927@nixpkgs.nixlore.dev>
In-Reply-To: <242966@nixpkgs.nixlore.dev>
References: <242966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242966#issuecomment-1639719927
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this problem out. We'll try to fix the build script for Darwin, or we even might separate the python wrapper (which requires this `py0`, but is not required by Nickel itself in any way) in another repo in the short term, it has just caused a lot of trouble for building already. In the meantime I tend to think @YorikSar's dirty fix is the shortest path to getting something which works again.
