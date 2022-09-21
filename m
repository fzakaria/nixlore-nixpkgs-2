From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 17:43:17 +0000
Message-ID: <180724.c1254027787@nixpkgs.nixlore.dev>
In-Reply-To: <180724@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#issuecomment-1254027787
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At `happy-eyeballs`, the package `ipaddr` already propagates `domain-name`.
Meaning: On removing `domain-name`, it will still work.
Is that desirable? @vbgl
