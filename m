From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epgstation.updateScript: Fix eval and clean up
Date: Wed, 05 Oct 2022 21:24:56 +0000
Message-ID: <194648.c1268993837@nixpkgs.nixlore.dev>
In-Reply-To: <194648@nixpkgs.nixlore.dev>
References: <194648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194648#issuecomment-1268993837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently testing the update script with `nix-shell maintainers/scripts/update.nix --argstr commit true --argstr path epgstation` after downgrading the version with `update-source-version epgstation 2.6.19` and committing.
