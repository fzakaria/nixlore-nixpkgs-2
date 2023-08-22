From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: extract GRUB EFI boot logic and offer systemd-boot as an alternative
Date: Tue, 22 Aug 2023 20:05:33 +0000
Message-ID: <246441.c1688849921@nixpkgs.nixlore.dev>
In-Reply-To: <246441@nixpkgs.nixlore.dev>
References: <246441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246441#issuecomment-1688849921
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on what I read, I can imagine that the nixos-generators module for ISO is overriding this one module, unfortunately, you are composing things which were not built to be composable.

I believe that https://github.com/NixOS/nixpkgs/pull/249218 PR is better suited for this usecase. I will build an ISO there and post it for people to test if needed.
