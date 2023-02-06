From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dia: fix darwin build
Date: Mon, 06 Feb 2023 14:15:13 +0000
Message-ID: <214737.c1419149578@nixpkgs.nixlore.dev>
In-Reply-To: <214737@nixpkgs.nixlore.dev>
References: <214737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214737#issuecomment-1419149578
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just set `CXXFLAGS = "-std=c++17";` instead of fetching from a non-merged MR?
