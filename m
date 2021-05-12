From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_7: misc improvements for lldClang
Date: Wed, 12 May 2021 03:33:46 +0000
Message-ID: <120790.c839406913@nixpkgs.nixlore.dev>
In-Reply-To: <120790@nixpkgs.nixlore.dev>
References: <120790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120790#issuecomment-839406913
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was failing eval but I merged as part of #122655 which wasn't. Bisecting `--first-parent` won't be any worse because there is just one merge commit for the downstream PR.
