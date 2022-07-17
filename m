From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Sun, 17 Jul 2022 20:31:36 +0000
Message-ID: <173889.c1186602520@nixpkgs.nixlore.dev>
In-Reply-To: <173889@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#issuecomment-1186602520
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `pre-commit` on aarch64-darwin by means of breaking `dotnet-sdk` for all of darwin due to bringing in `autopatchelf`, which is Linux only.
