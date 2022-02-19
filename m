From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: only build on linux
Date: Sat, 19 Feb 2022 00:00:26 +0000
Message-ID: <160241.c1045386611@nixpkgs.nixlore.dev>
In-Reply-To: <160241@nixpkgs.nixlore.dev>
References: <160241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160241#issuecomment-1045386611
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this so `pkgs.kubernetes` has a symlink from `pkgs.kubectl` instead of building its own `kubectl`.
