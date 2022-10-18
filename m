From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: now uses nixpkgs.hostPlatform
Date: Tue, 18 Oct 2022 14:53:32 +0000
Message-ID: <195681.c1282524833@nixpkgs.nixlore.dev>
In-Reply-To: <195681@nixpkgs.nixlore.dev>
References: <195681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195681#issuecomment-1282524833
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth do containers potentially use a different nixpkgs version for evaluating the nixos config of the container? Otherwise the `if options.nixpkgs?hostPlatform` check would be unnecessary

They do: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/nixos-containers.nix#L480
