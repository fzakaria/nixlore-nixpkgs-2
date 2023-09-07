From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools.bootstrapTools: fix eval on darwin
Date: Thu, 07 Sep 2023 01:34:59 +0000
Message-ID: <253759.c1709335890@nixpkgs.nixlore.dev>
In-Reply-To: <253759@nixpkgs.nixlore.dev>
References: <253759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253759#issuecomment-1709335890
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! The top-level system is an alias and I have aliases disabled and on line 16 `with ...pkgs` is used.
