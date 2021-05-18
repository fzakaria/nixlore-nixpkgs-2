From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 18 May 2021 08:34:03 +0000
Message-ID: <121555.c842972514@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-842972514
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/beam this PR introduces mix2nix, a tool for generating a deps.nix file from a mix.lock.
As far as I'm concerned, it's good to merge.
I'm leaving this open a couple of days in case you want to have a look.

Usage is not immediately clear, but there should be a following PR to integrate it into mixRelease and update the docs.
What is testable here is just generating a deps.nix file and that it should build properly.
