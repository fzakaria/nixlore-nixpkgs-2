From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: Fix statedirectory issue after upgrade
Date: Thu, 28 Jul 2022 21:51:27 +0000
Message-ID: <182744.c1198667667@nixpkgs.nixlore.dev>
In-Reply-To: <182744@nixpkgs.nixlore.dev>
References: <182744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182744#issuecomment-1198667667
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream intends to remove both `static` and `webroot` in the future. As such i propose merging and backporting this as a temporary fix.
