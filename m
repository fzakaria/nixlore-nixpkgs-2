From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 17:49:41 +0000
Message-ID: <259039.c1749383565@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749383565
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usage of pkgs.pkgsStatic is usually frowned upon inside nixpkgs (because it reimports nixpkgs I believe)

But this inside NixOS ;). I think that is a very meaningful difference; I don't mind at all if a given NixOS needs more Nixpkgs. e.g. for UEFI, other firmware, etc. etc.
