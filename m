From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 08 Jul 2022 18:37:27 +0000
Message-ID: <168826.c1179265023@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1179265023
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, having *stock unmodified* upstream U-Boot [and tooling] is acceptable and desirable in Nixpkgs. Downstream U-Boot may or may not, I guess it depends on the specifics.

As long as it's understood that it's not meant to be automatically managed by the lifecycle of NIxOS (e.g. no auto-upgrades).
