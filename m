From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: inherit from __splicedPackages to fix cross
Date: Sat, 18 Mar 2023 16:28:07 +0000
Message-ID: <220374.c1474900024@nixpkgs.nixlore.dev>
In-Reply-To: <220374@nixpkgs.nixlore.dev>
References: <220374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220374#issuecomment-1474900024
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plasma5Packages is a different set and different file and it doesn't use makeScopeWithSplicing so the overrideScope you're using is the deprecated overrideScope which has the arguments flipped and thats why you're getting the infinite recursion

you shouldn't be getting any of the warnings introduced in this PR
