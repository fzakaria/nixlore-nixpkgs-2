From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman 3.0.0 - hash mismatch in fixed-output derivation
Date: Sun, 14 Feb 2021 22:05:19 +0000
Message-ID: <113148.c778849156@nixpkgs.nixlore.dev>
In-Reply-To: <113148@nixpkgs.nixlore.dev>
References: <113148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113148#issuecomment-778849156
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird, podman 3.0.0 seems to build on hydra https://hydra.nixos.org/job/nixpkgs/trunk/podman.x86_64-linux and I can't find where the hash `sha256-gXevySd4zzByK7ByRK9NOKYc63/5qYwo3F8JHo6IMZA=` is defined.

@zowoq do you have any idea why it's failing?
