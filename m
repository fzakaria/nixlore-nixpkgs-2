From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Tue, 01 Aug 2023 14:07:26 +0000
Message-ID: <123841.c1660407349@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#issuecomment-1660407349
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Do you happen to recall why the tmpfiles rule is configured to only run on boot? (`L!` vs `L`)
Just checking that there's a reason. If so, I may do a PR to mention in the option description so people know to reboot.
