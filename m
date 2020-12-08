From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 04:42:05 +0000
Message-ID: <105026.c740371289@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-740371289
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does nixpkgs support anything like Debian's multiarch? I'm wondering if it would be feasible to default to `aarch64-darwin` but fall back to `x86_64-darwin` for packages that aren't supported on Apple Silicon yet.

See https://github.com/NixOS/nix/pull/4310 for some support in Nix. So you can use `system = x86_64-darwin` or `system = aarch64-darwin` to nixpkgs
