From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Mon, 06 Mar 2023 20:08:26 +0000
Message-ID: <217084.c1456894554@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1456894554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this in [todays Nixpkgs Architecture Team](https://discourse.nixos.org/t/2023-03-06-nixpkgs-architecture-team-meeting-31/26070#vendored-rust-cargolocks-5) meeting. We think that the size increase is too much and recommend instead just updating the `cargoSha256`'s.
