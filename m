From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable lxd socket and not service
Date: Thu, 10 Aug 2023 19:17:35 +0000
Message-ID: <207048.c1673775537@nixpkgs.nixlore.dev>
In-Reply-To: <207048@nixpkgs.nixlore.dev>
References: <207048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207048#issuecomment-1673775537
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `systemd.services.lxd.wantedBy = lib.mkForce [];` is the best way to handle this.
