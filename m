From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: fix build
Date: Sat, 08 Apr 2023 09:30:53 +0000
Message-ID: <225266.c1500843449@nixpkgs.nixlore.dev>
In-Reply-To: <225266@nixpkgs.nixlore.dev>
References: <225266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225266#issuecomment-1500843449
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargoPatches` must be kept, if the magnum-opus git link in toml is not patched it will error when cargo vendor.
https://github.com/NixOS/nixpkgs/pull/225266/files#diff-e0c1c836b77765ec99b95355a8ca8e0fdc375d6592d1717a0ae571606950e681L44-L45
