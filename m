From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 17:06:48 +0000
Message-ID: <134913.c924184317@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-924184317
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `-lglm` reference comes from `nixpkgs` patch: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch (cc @Ma27 )

But I know almost nothing about `cmake`'s `target_link_libraries()` mechanics.
