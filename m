From: "walkah" <walkah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Thu, 25 Nov 2021 16:51:52 +0000
Message-ID: <141148.c979356802@nixpkgs.nixlore.dev>
In-Reply-To: <141148@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#issuecomment-979356802
X-GitHub-Login: walkah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to use `buildGo117Module` which, in my testing, builds okay on `x86_64-darwin` and seems to fix building on linux as well.
