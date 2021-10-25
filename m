From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 25 Oct 2021 15:15:45 +0000
Message-ID: <119110.c951032296@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-951032296
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error on staging has to do with the coreutils upgrade.
If you want to test without the coreutils upgrade, the switch is https://github.com/NixOS/nixpkgs/pull/141684/commits/d008d01cce6f55a23c473ce819e64ce62150c578#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R4218
You have to change the conditional to use version 8.
Since this is a change to coreutils it might take a while to rebuild everything.
