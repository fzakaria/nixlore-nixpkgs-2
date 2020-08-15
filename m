From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: Only chmod/chown certificate files when changed.
Date: Sat, 15 Aug 2020 12:35:59 +0000
Message-ID: <95498.c674391484@nixpkgs.nixlore.dev>
In-Reply-To: <95498@nixpkgs.nixlore.dev>
References: <95498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95498#issuecomment-674391484
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostRun being conditional on KEY_CHANGED was introduced in 8e88b8dce2826d4b3a55c9ac182574a69caf26a2 by @immae.

This seems like a reasonable change, but I would kindly defer to the @NixOS/acme team.
