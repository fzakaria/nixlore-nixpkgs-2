From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.9.6 -> 0.9.7
Date: Mon, 28 Jun 2021 14:50:17 +0000
Message-ID: <128307.c869750521@nixpkgs.nixlore.dev>
In-Reply-To: <128307@nixpkgs.nixlore.dev>
References: <128307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128307#issuecomment-869750521
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 excellent point. No, I was trying to use it with the features introduced in https://github.com/NixOS/nixpkgs/pull/122158, but that didn't work (one of the hashes in the `Cargo.lock` seems to be too short for Nix), so I went back to the usual approach, but forgot to remove the file.

Removed it, thanks for the thorough review!

/cc @danieldk in case you've seen errors like this one before.
