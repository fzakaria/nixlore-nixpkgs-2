From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 12 Feb 2021 21:45:01 +0000
Message-ID: <110615.c778471741@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-778471741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wtay @pv, we want to make pipewire configurable in NixOS through NixOS options. Basically we convert our own nix data structures to pipewire configuration format (see https://github.com/NixOS/nixpkgs/pull/110615/files#diff-6c167307e84d42c088d640f1859ad87e6c8cb15c1ce2353361eac78b5351027eR58). Do you see a way within the format that would allow us to use upstream defaults while still allowing all configuration items to be imported without importing all upstream defaults in our module?
