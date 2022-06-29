From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detects parallels virtualization
Date: Wed, 29 Jun 2022 13:34:52 +0000
Message-ID: <179487.c1169988791@nixpkgs.nixlore.dev>
In-Reply-To: <179487@nixpkgs.nixlore.dev>
References: <179487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179487#issuecomment-1169988791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@catap you might be able to set `systemd.package` with a custom override, and not rebuild the world, while nixpkgs waits for a new (point) release containing this.

Can you drop the systemd changes from this PR, and add a comment to the perl script, stating this detection is pending on systemd PR `<link>` ?
