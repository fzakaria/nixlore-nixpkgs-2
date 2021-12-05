From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically generate completion for haskell packages with optparse-applicative
Date: Sun, 05 Dec 2021 17:19:56 +0000
Message-ID: <147722.c986268266@nixpkgs.nixlore.dev>
In-Reply-To: <147722@nixpkgs.nixlore.dev>
References: <147722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147722#issuecomment-986268266
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably wiser to add a setup hook to `optparse-applicative` itself which would be executed by reverse dependencies of it.
