From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Mon, 03 Apr 2023 19:54:37 +0000
Message-ID: <169613.c1494891113@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1494891113
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't want nixos's oomd to kill things by default, why not just disable the daemon by default? That would allow us to change the configuration defaults to something useful, rather than a no-op.

(Correct me if I'm wrong, but the current configuration is a no-op, right?)
