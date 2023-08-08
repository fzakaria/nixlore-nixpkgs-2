From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: fix Python bindings
Date: Tue, 08 Aug 2023 16:11:30 +0000
Message-ID: <247435.c1669911996@nixpkgs.nixlore.dev>
In-Reply-To: <247435@nixpkgs.nixlore.dev>
References: <247435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247435#issuecomment-1669911996
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't install Python packages system-wide like that. You need to use `python3.withPackages`. See: https://nixos.org/manual/nixpkgs/stable/#environment-defined-in-etcnixosconfiguration.nix
