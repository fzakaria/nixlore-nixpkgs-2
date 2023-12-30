From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: exclude default gateway route for bridged interfaces with networkd
Date: Sat, 30 Dec 2023 13:42:27 +0000
Message-ID: <166179.c1872530646@nixpkgs.nixlore.dev>
In-Reply-To: <166179@nixpkgs.nixlore.dev>
References: <166179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166179#issuecomment-1872530646
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The defaultGateway isn't configured on each interface anymore, so this change is obsolete -> closing.

Side-note, I don't think it's a good idea to force something with a priority higher than `mkForce`.
