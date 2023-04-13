From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Thu, 13 Apr 2023 00:37:00 +0000
Message-ID: <225938.c1506144914@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1506144914
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe "allow all lints when compiling" is better.

+1 for me, but does that mean it would have to be in all of `cargoBuildHook`, `cargoCheckHook` and `cargoNextestHook`?
