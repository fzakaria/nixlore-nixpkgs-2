From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Wed, 09 Feb 2022 12:18:40 +0000
Message-ID: <157645.c1033701200@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1033701200
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abathur@27d5923 looks good. Sharness was so simple, that I didn't care for it being rebuilt when extensions change. But your solution is, of course, proper.

Regarding `flux-sharness`, this is not what the extensions were meant for. Flux is distributing its own test library, and that is fine. The extensions were meant to be distributed across projects and maintained independent of projects. This is not what Flux wants and would no apply for a sharnessExtension in this case.
