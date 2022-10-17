From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pulumi: fix hash
Date: Mon, 17 Oct 2022 11:26:43 +0000
Message-ID: <196039.c1280709648@nixpkgs.nixlore.dev>
In-Reply-To: <196039@nixpkgs.nixlore.dev>
References: <196039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196039#issuecomment-1280709648
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it would be a good idea to either not automatically use `pulumi-bin`'s version for the Python package or to change the `update.sh` script to also output the Python package's hash.
