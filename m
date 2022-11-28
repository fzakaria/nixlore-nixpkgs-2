From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlaunch: fix build on aarch64-linux
Date: Mon, 28 Nov 2022 09:32:49 +0000
Message-ID: <203423.c1328782383@nixpkgs.nixlore.dev>
In-Reply-To: <203423@nixpkgs.nixlore.dev>
References: <203423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203423#issuecomment-1328782383
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also just disabed the build on darwin because it's broken (patchelf not found, and I believe upstream only supports Linux anyway).
