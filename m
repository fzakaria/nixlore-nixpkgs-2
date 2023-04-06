From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice pulls in a number of build dependencies
Date: Thu, 06 Apr 2023 02:39:03 +0000
Message-ID: <224801.c1498410747@nixpkgs.nixlore.dev>
In-Reply-To: <224801@nixpkgs.nixlore.dev>
References: <224801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224801#issuecomment-1498410747
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might also be related to my commit disabling the multiple outputs of libreoffice.unwrapped - 699d543 (#221192).

Possibly, but the kde deps also pull in the qmake binary as an example which is obviously wrong.

> For sure trying to stop using this symlinkJoined derivation will be a good attempt.

We still need a mechanism to provide a collection of the various dependencies due to how the LO build infra works because we do not want to go back to manual patching.
