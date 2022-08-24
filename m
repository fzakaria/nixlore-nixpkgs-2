From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: Fix ineffective warning
Date: Wed, 24 Aug 2022 09:05:13 +0000
Message-ID: <185153.c1225442604@nixpkgs.nixlore.dev>
In-Reply-To: <185153@nixpkgs.nixlore.dev>
References: <185153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185153#issuecomment-1225442604
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `boot.enableContainers` is enabled by default, we get this warning even when we have no NixOS container.
