From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glimpse fails to launch: "GEGL operation missing"
Date: Tue, 03 Aug 2021 20:49:16 +0000
Message-ID: <132405.c892155979@nixpkgs.nixlore.dev>
In-Reply-To: <132405@nixpkgs.nixlore.dev>
References: <132405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132405#issuecomment-892155979
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aha, I found the problem: `nix-shell -p graphviz --run glimpse` works just fine, and adding graphviz to environment.systemPackages fixes it permanently. see e.g. https://dev.getsol.us/T9486
