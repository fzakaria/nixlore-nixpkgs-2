From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 2.5.0 -> 2.5.2
Date: Wed, 17 Feb 2021 07:39:39 +0000
Message-ID: <112973.c780368403@nixpkgs.nixlore.dev>
In-Reply-To: <112973@nixpkgs.nixlore.dev>
References: <112973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112973#issuecomment-780368403
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `installShellFiles`

I also tried to add an install check but `--help` exits with an error code & piping to grep is probably exiting on pipefail.
Can change that later
