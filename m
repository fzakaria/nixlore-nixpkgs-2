From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: fix enableMySQL (use libmysqlclient.dev)
Date: Wed, 12 May 2021 14:35:40 +0000
Message-ID: <122693.c839824247@nixpkgs.nixlore.dev>
In-Reply-To: <122693@nixpkgs.nixlore.dev>
References: <122693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122693#issuecomment-839824247
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c0825ddbe925d50be9c1068546a51e34e1835903 / d44e1ac0a7447d7c5ad7a2b3eb79618783511bab (on 20.09) the `include` folder is in the dev output - so I would guess it's broken since at least September 2020 but fell through the cracks due to not being build by default.

I cherry-picked the commit onto release-20.09 and the build succeeds with the patch applied. I can create a backport PR if needed.
