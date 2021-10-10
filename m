From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Sun, 10 Oct 2021 01:06:15 +0000
Message-ID: <141148.r775619045@nixpkgs.nixlore.dev>
In-Reply-To: <141148@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#pullrequestreview-775619045
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't build. Tailscale 1.16 requires Go 1.17, which is disabled in Nix currently due to macOS nonsense blocking `buildGo117Module`. How did you get this to build? The PR says you tested resulting binaries.
