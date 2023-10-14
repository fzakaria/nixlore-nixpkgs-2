From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.syncthing-many-devices: init
Date: Sat, 14 Oct 2023 23:06:52 +0000
Message-ID: <260306.c1763203312@nixpkgs.nixlore.dev>
In-Reply-To: <260306@nixpkgs.nixlore.dev>
References: <260306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260306#issuecomment-1763203312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, you also check whether the `gui` and `options` settings are set... Thanks for explaining! I made the configuration, and the testScript code even more robust, and I managed to prove your issue! I marked the PR as ready for review, and your approval is welcome.
