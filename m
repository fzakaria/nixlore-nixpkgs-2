From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 19 Feb 2022 14:52:56 +0000
Message-ID: <98455.c1046035541@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-1046035541
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that this has hardened the service so hard it has no more access to the ssh key in the end? I moved the ssh key into `/etc` in the end, which seems to work, but everywhere else it just fails.
