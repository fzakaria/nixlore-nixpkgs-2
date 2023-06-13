From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: 12.2.0 -> 12.3.0
Date: Tue, 13 Jun 2023 12:22:39 +0000
Message-ID: <232075.c1589198406@nixpkgs.nixlore.dev>
In-Reply-To: <232075@nixpkgs.nixlore.dev>
References: <232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1589198406
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. `gcc13.cc` seems to build in parallel just fine while `gcc.cc` is slow. I would say it's an issue of bootstrapTool's `make`.
