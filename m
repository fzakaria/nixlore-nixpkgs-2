From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05: nixops fails with "waiting for exclusive access to the Nix store for ca drvs "
Date: Fri, 27 May 2022 10:31:55 +0000
Message-ID: <174900.c1139493106@nixpkgs.nixlore.dev>
In-Reply-To: <174900@nixpkgs.nixlore.dev>
References: <174900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174900#issuecomment-1139493106
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To exhibit the bug, ``experimental-features =  ca-derivations`` must be enabled systemwide on the target machine. Another workaround is to disable it.
