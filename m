From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging-next] ocaml fixes due to findlib changes
Date: Mon, 06 Sep 2021 01:42:00 +0000
Message-ID: <136821.c913277464@nixpkgs.nixlore.dev>
In-Reply-To: <136821@nixpkgs.nixlore.dev>
References: <136821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136821#issuecomment-913277464
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a more correct solution is to have findlib add createOcamlDestDir to postHooks, instead of preConfigureHooks? Causes many more rebuilds though, so not sure if it's appropriate for a staging-next fix.
