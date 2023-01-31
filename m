From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 31 Jan 2023 16:06:35 +0000
Message-ID: <207552.c1410655163@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1410655163
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edel-km oh right, I also went through `pkgs/os-specific/linux/kernel/common-config.nix` and simply commented out the options listed in the error message. (I was building from a local nixpkgs checkout anyway, not sure how to do it with an override)
