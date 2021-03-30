From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs: remove failing integration test
Date: Tue, 30 Mar 2021 14:56:35 +0000
Message-ID: <118072.c810330534@nixpkgs.nixlore.dev>
In-Reply-To: <118072@nixpkgs.nixlore.dev>
References: <118072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118072#issuecomment-810330534
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel very strongly that this is the wrong way to tackle this issue. The test isn't even part of the tested set, so I don't see how it could block anything.

Firefox should mostly come from the cache: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.firefox-unwrapped.x86_64-linux/all

The bitwarden tests fail regardless.

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.bitwarden.sqlite.x86_64-linux/all
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.bitwarden.postgresql.x86_64-linux/all
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.bitwarden.mysql.x86_64-linux/all
