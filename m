From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: fix cross-compilation
Date: Mon, 23 May 2022 09:27:33 +0000
Message-ID: <174049.c1134420129@nixpkgs.nixlore.dev>
In-Reply-To: <174049@nixpkgs.nixlore.dev>
References: <174049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174049#issuecomment-1134420129
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking to @mweinelt, it seems to be a good idea to target `master` with this PR and to merge it once staging-next is in, backporting this to release-22.05.
This way we can skip staging altogether because it's not a mass-rebuild anymore.
