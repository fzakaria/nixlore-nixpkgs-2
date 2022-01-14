From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Fri, 14 Jan 2022 16:22:24 +0000
Message-ID: <155017.c1013267365@nixpkgs.nixlore.dev>
In-Reply-To: <155017@nixpkgs.nixlore.dev>
References: <155017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155017#issuecomment-1013267365
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the issue of the boot being delayed, but instead the `network-address-${device}` service now fails immediately.

I think we might want to remove the `wantedBy = network.setup.service` instead. But I don't know if this makes sense?
