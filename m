From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: Cross-compilation fix
Date: Fri, 15 Apr 2022 19:04:17 +0000
Message-ID: <168734.c1100296923@nixpkgs.nixlore.dev>
In-Reply-To: <168734@nixpkgs.nixlore.dev>
References: <168734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168734#issuecomment-1100296923
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would've made more sense to use the conditional, thus bypassing the need to go to staging due to a lack of needing rebuilds on the existing platforms.
