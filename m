From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deprecate docbook options
Date: Sat, 21 Jan 2023 14:53:09 +0000
Message-ID: <210917.c1399265785@nixpkgs.nixlore.dev>
In-Reply-To: <210917@nixpkgs.nixlore.dev>
References: <210917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210917#issuecomment-1399265785
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we had to add another derivation (to not pull optionsJSON into system runtime closures), but that does work. it is a bit of a hack, but with any luck we'll only need it until 23.11 :grimacing: 

the question of what to do with module *chapters* unfortunately remains, but since we've so far not seen an out-of-tree module add chapters to the manual we're inclined to not go through a deprecation period for that and switch `meta.doc` attrs from xml to md in one step.
