From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Tue, 06 Dec 2022 00:02:12 +0000
Message-ID: <204686.c1338388126@nixpkgs.nixlore.dev>
In-Reply-To: <204686@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#issuecomment-1338388126
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently not possible with `librsvg` since it is not using `buildRustPackage` or `cargoBuildHook`, I can do it for `rav1e` though
