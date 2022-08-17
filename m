From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.10.0 -> 1.10.1
Date: Wed, 17 Aug 2022 07:21:56 +0000
Message-ID: <185189.c1217558744@nixpkgs.nixlore.dev>
In-Reply-To: <185189@nixpkgs.nixlore.dev>
References: <185189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185189#issuecomment-1217558744
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I understood what I got wrong, the `verify-attestation` subcommand is only available in 1.8.0 when the PKCS11 support is not enabled which is not our case by default. Opened #187071 to backport the patch for the case where the PKCS11 support is disabled.
