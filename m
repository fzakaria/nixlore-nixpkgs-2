From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman API Service fails to start
Date: Thu, 06 Oct 2022 07:45:23 +0000
Message-ID: <194155.c1269509643@nixpkgs.nixlore.dev>
In-Reply-To: <194155@nixpkgs.nixlore.dev>
References: <194155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194155#issuecomment-1269509643
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the systemd unit needs to be patched to contain the nix store path to podman?

This was done in https://github.com/NixOS/nixpkgs/commit/f063970e50f9c8460398988c0fe3b3e96082c8eb
