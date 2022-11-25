From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: use Z3 4.8
Date: Fri, 25 Nov 2022 22:23:05 +0000
Message-ID: <202928.c1327914261@nixpkgs.nixlore.dev>
In-Reply-To: <202928@nixpkgs.nixlore.dev>
References: <202928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202928#issuecomment-1327914261
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure that this would break SMT proofs, which the build won't show because HOL does not use smt. Can you please test e.g. this AFP entry: https://www.isa-afp.org/theories/simplex/#Simplex.html
