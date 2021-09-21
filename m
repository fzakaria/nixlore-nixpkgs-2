From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 17:39:37 +0000
Message-ID: <134913.c924211264@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-924211264
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, that patch is wrong.

Well, back then it was valid, because it fixed a bunch of CMake-related issues in EmptyEpsilon :-) 

It seems as if the `lib/cmake` has slightly changed which is why CMake erronesouly assumes `-lglm` now. However, I don't have the specifics in mind currently, so if you're willing to fix it, that'd be appreciated :)
