From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Fri, 09 Sep 2022 18:51:26 +0000
Message-ID: <185967.c1242348787@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1242348787
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, @lheckemann posted a patch to the above issue: https://gitlab.com/interception/linux/tools/-/issues/58#note_1078552203

I think it would be best to just apply that patch to our interception-tools package, then we don't need to update the documentation and the NixOS module can work as-is.
