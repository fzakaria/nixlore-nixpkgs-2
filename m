From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: handle json targets
Date: Sat, 15 Aug 2020 23:28:22 +0000
Message-ID: <95405.c674457439@nixpkgs.nixlore.dev>
In-Reply-To: <95405@nixpkgs.nixlore.dev>
References: <95405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95405#issuecomment-674457439
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so the target based on the hostPlatform is already implemented (this the rust.toRustTarget) thing. Using a target json file is useful for scenarios such as OS development where you want to compile one project specially (e.g. to run on bare metal while blacklisting certain asm instructions). See https://github.com/NixOS/nixpkgs/pull/95542 for a better version of this PR
