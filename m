From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 31 Jul 2023 17:17:21 +0000
Message-ID: <243777.c1658812784@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1658812784
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `substituteInPlace` won't fail if there are no matches in the source file - it will print a warning, but it will not fail the build.
