From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Thu, 20 Jul 2023 04:06:13 +0000
Message-ID: <243820.c1643097725@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1643097725
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix reverted because it broke basically the entire nixos test suite: https://github.com/NixOS/nixpkgs/pull/244445
