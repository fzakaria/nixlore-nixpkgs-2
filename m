From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 07:14:53 +0000
Message-ID: <253218.c1704735673@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1704735673
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can drop caaf16e455b83b74e22218b3c0186d6f0ed7c039 if it isn't wanted, but I thought it would be nice to make the actual wrapper and `wrapper.nix`'s `postBuild` simpler.
