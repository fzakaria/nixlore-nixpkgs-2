From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Tue, 01 Mar 2022 09:04:26 +0000
Message-ID: <162317.c1055182992@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1055182992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra has done many evaluation attempts in the past few days, as I increased the frequency to 10/day in hope that at least sometimes we could get lucky and fit the RAM, but apparently we're too high now.  Now I also tried with empty `limitedSupportedSystems`.

/cc @grahamc
