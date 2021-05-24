From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ap-normalize on macOS
Date: Mon, 24 May 2021 10:26:26 +0000
Message-ID: <124224.c846946281@nixpkgs.nixlore.dev>
In-Reply-To: <124224@nixpkgs.nixlore.dev>
References: <124224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124224#issuecomment-846946281
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move this override to `configuration-darwin.nix`, as it is platform specific. Also please report this as an issue for `ap-normalize` upstream and link that issues — I'd like to get some indication from upstream that this doesn't indicate macOS is not supported at all…
