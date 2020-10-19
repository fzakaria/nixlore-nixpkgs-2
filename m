From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.3 -> 1.4
Date: Mon, 19 Oct 2020 07:30:46 +0000
Message-ID: <98199.c711758060@nixpkgs.nixlore.dev>
In-Reply-To: <98199@nixpkgs.nixlore.dev>
References: <98199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98199#issuecomment-711758060
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the name of the agda package here should not have a version number, i.e. it should be `agdaPackages.agda-stdlib` and not `agdaPackages.agda-stdlib-1.4`. The convention for the latter is that sometimes, old legacy versions or new preview versions are added. But the released, up-to-date version should not have a version number.
