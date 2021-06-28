From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: minimize and improve derivation
Date: Mon, 28 Jun 2021 08:28:02 +0000
Message-ID: <127989.r693687743@nixpkgs.nixlore.dev>
In-Reply-To: <127989@nixpkgs.nixlore.dev>
References: <127989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127989#pullrequestreview-693687743
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work on my system.

Haven't rebooted though, just made sure appgate was working before upgrade, applied the patch to my nixpkgs checkout, rebuilt the system with `nixos-rebuild test`, made sure appgate services was restarted recently and managed to connect again.

Reviewed-by: etu <etu@users.noreply.github.com>
