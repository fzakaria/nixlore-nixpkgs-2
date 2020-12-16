From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.12.6 -> 1.13.0
Date: Wed, 16 Dec 2020 12:38:01 +0000
Message-ID: <105698.c746227352@nixpkgs.nixlore.dev>
In-Reply-To: <105698@nixpkgs.nixlore.dev>
References: <105698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105698#issuecomment-746227352
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no. Yes, because security fixes. No, because upstream (and I guess us?) don't do a good enough job of explaining that `gitea` has no stable version. `gitea` major version updates can (and sometimes do) break your setup. Ideally I would keep the NixOS module on our `stable` branch, but remove the package and only have it in `master`... but that isn't how our repos work. So yes, we should port this to stable.
