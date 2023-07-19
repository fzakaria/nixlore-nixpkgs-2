From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Wed, 19 Jul 2023 19:34:43 +0000
Message-ID: <242019.c1642648713@nixpkgs.nixlore.dev>
In-Reply-To: <242019@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#issuecomment-1642648713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ERROR] (mdbook::utils):    Caused By: The "linkcheck" renderer failed

Is this just the linkcheck plugin? Can we just disable that by making mdbook-linkcheck optional?
