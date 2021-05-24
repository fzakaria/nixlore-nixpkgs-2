From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix jupyterlab on darwin
Date: Mon, 24 May 2021 18:42:11 +0000
Message-ID: <124101.c847251477@nixpkgs.nixlore.dev>
In-Reply-To: <124101@nixpkgs.nixlore.dev>
References: <124101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124101#issuecomment-847251477
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would the version of `nix` matter? I don't really understand how these tests could pass in a darwin sandbox. They spin-up an HTTP server and then try to connect to it, a pattern which for me always fails in packages that don't use `__darwinAllowLocalNetworking=true`.

Maybe someone else can settle this for us if Hydra is too slow.
