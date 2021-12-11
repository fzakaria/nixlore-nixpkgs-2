From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: Short-circuit unmatchedDefns when configs is empty
Date: Sat, 11 Dec 2021 13:36:03 +0000
Message-ID: <144022.c991646759@nixpkgs.nixlore.dev>
In-Reply-To: <144022@nixpkgs.nixlore.dev>
References: <144022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022#issuecomment-991646759
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't invested much time but apparently this broke the way `extraArgs` are passed to module. My `morph`  deployments now don't get the `name` attribute passed to modules anymore and thus I am unable to extract the current nodes name in a module (without resorting to other module system parameters).  It looks like @eadwu ran into the same issue but simply reverted it locally?
