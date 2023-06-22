From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Thu, 22 Jun 2023 01:25:26 +0000
Message-ID: <140669.c1601890631@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#issuecomment-1601890631
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this PR successfully for a while now and made a few changes. The current NixOS container module allows using an existing nixosConfiguration or path so I've implemented a similar feature in my branch. I also added an option to allow using a specialisation of the container's nixosConfiguration. [containers-next default.nix](https://github.com/Princemachiavelli/nixpkgs/blob/jhoffer-23.05/nixos/modules/virtualisation/containers-next/default.nix)

A clever use case for these features is you can easily deploy a production container and then a development/test specialisation of that same container.

I still have a bit to clean up but I thought I'd just comment on my experience with this PR which has been great.
