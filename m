From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Wed, 23 Dec 2020 12:00:14 +0000
Message-ID: <107395.c750223947@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-750223947
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed 0.4.5 to hackage, which includes the [`sysctl.h` guard](https://github.com/jonascarpay/apecs/blob/900b41fb2803c157254f4189f3f5119c4fa19ea8/apecs-physics/Chipmunk2D/src/cpHastySpace.c#L11-L13). Thanks for letting me know.
