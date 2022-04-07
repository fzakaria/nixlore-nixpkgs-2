From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Thu, 07 Apr 2022 18:07:00 +0000
Message-ID: <162317.c1092052267@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1092052267
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know exactly, but the RAM insufficiency came just from the large number of NixOS tests in a single evaluation.  100k normal builds in a single evaluation was OK.
