From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Sat, 02 Jan 2021 13:33:50 +0000
Message-ID: <97465.c753474388@nixpkgs.nixlore.dev>
In-Reply-To: <97465@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#issuecomment-753474388
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if adding `strictDeps = true` is enough to solve the problem. patchShebangs is smart enough to distinguish what is in PATH for build and what would be in PATH on the target.
