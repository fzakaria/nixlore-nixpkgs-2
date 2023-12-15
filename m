From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Fri, 15 Dec 2023 18:19:05 +0000
Message-ID: <244803.c1858306506@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1858306506
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those running Immich inside Docker but with PostgreSQL under NixOS, to update to 1.91.0 you need the `pgvecto.rs` PostgreSQL extension.

I've managed to (kinda) package it with the release binary (I did not try to build from source, seems to be a bit complicated because you need `cargo-pgrx`).
Here is the commit in my config updating to 1.91.0 if you want to copy the package: https://github.com/diogotcorreia/dotfiles/commit/7676201683a3785ef17eff9f4ad3295375c670bd
Suggestions are welcome!
