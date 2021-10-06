From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: Improve socket handling
Date: Wed, 06 Oct 2021 09:44:13 +0000
Message-ID: <140668.c935859392@nixpkgs.nixlore.dev>
In-Reply-To: <140668@nixpkgs.nixlore.dev>
References: <140668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140668#issuecomment-935859392
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slices are now tested as well. It seem slike systemd just aplies the new limits when I change the slice and do `systemctl daemon-reload`.
Same goes with paths.
