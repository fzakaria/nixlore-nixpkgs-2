From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: Remove outdated patch
Date: Tue, 16 Feb 2021 10:38:15 +0000
Message-ID: <113288.c779749153@nixpkgs.nixlore.dev>
In-Reply-To: <113288@nixpkgs.nixlore.dev>
References: <113288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113288#issuecomment-779749153
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it works for me again, too.

Edit:
Here is what I ran
```
nix-env -I nixpkgs=$(pwd) -f "<nixpkgs>" -iA haskellPackages.Agda
```
