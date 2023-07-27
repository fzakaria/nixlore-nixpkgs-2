From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tools: rework argv0 parsing
Date: Thu, 27 Jul 2023 07:17:07 +0000
Message-ID: <245675.c1653039959@nixpkgs.nixlore.dev>
In-Reply-To: <245675@nixpkgs.nixlore.dev>
References: <245675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245675#issuecomment-1653039959
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.tpm2-pytss` tests happen to rely on `tpm2 --version` returning its version and will fail if it returns exit code 1.
