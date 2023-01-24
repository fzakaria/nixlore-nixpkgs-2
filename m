From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 24 Jan 2023 20:08:42 +0000
Message-ID: <209304.c1402559385@nixpkgs.nixlore.dev>
In-Reply-To: <209304@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#issuecomment-1402559385
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it should work now, thanks again for the patch.
I had to create a separate derivation for the source. This is because I'm using using `sourceRoot` inside the derivation which builds the individual migrations and that would otherwise require me to change the patches to apply to the child directories instead and to apply each patch only to the corresponding migration. Using a separate derivation just for patching is easier.
