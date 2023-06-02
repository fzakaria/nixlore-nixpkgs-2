From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Fri, 02 Jun 2023 12:25:16 +0000
Message-ID: <223593.c1573653643@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1573653643
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All plugins that aren't in `specialPlugins` are just downloaded from jetbrain's servers (and unzipped, in some cases). I don't see how being able to use `overrideAttrs` on these would help with updating them, and in the case of `specialPlugins`, they're constructed using `stdenv.mkDerivation`, so they should have `overrideAttrs`
