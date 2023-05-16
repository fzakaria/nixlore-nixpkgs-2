From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] vscode: 1.73.1 -> 1.77.3
Date: Tue, 16 May 2023 00:14:23 +0000
Message-ID: <232071.c1548784605@nixpkgs.nixlore.dev>
In-Reply-To: <232071@nixpkgs.nixlore.dev>
References: <232071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232071#issuecomment-1548784605
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need a backport, you will likely need to backport all changes made to vscode, vscodium and their extensions starting from https://github.com/NixOS/nixpkgs/pull/206007 to make sure vscode-with-extensions still work.

I am not sure if I am motivated to do so, e.g. the introduction of extensions.json can probably be a surprising (so, breaking?) changes for home-manager users, probably: https://github.com/nix-community/home-manager/issues/3507

A new NixOS release should be cut this month and hopefully we can re-start backporting things then.
