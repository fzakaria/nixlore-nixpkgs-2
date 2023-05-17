From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Wed, 17 May 2023 18:57:42 +0000
Message-ID: <232458.c1551903644@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1551903644
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mcwitt, what Nixpkgs commit are you on with your system `nixpkgs` channel (affecting `nix-shell --pure -p cudatoolkit --command nsys-ui`)? And which commit are you on in your nixpkgs checkout (affecting `nix-build . -A cudatoolkit`)?

Also does `nix-shell -p cudatoolkit --command nsys-ui` work for you?
