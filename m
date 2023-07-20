From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Thu, 20 Jul 2023 08:25:45 +0000
Message-ID: <244409.c1643496916@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1643496916
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integration test succeeded, https://github.com/NixOS/nixpkgs/runs/15106442611. Also, `nix build .#nixosTests.musescore` succeeds for me on master. It produces e.g. the following screenshot:

![image](https://github.com/NixOS/nixpkgs/assets/303489/99ef0378-2109-4b52-b860-65e1d038b004)

So this must be because of starting it in a shell. Probably, Qt plugin resolution or something like that fails when starting in a shell.
