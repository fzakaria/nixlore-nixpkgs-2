From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher, wrong executable path at shipped systemd user service.
Date: Thu, 02 Mar 2023 17:48:12 +0000
Message-ID: <218425.c1452271438@nixpkgs.nixlore.dev>
In-Reply-To: <218425@nixpkgs.nixlore.dev>
References: <218425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218425#issuecomment-1452271438
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please submit a pr replacing the path using `substituteInPlace` in `postInstall`
