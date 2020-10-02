From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Fri, 02 Oct 2020 18:43:56 +0000
Message-ID: <99301.c702897482@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-702897482
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it doesn't. Without nix-shell I get `/nix/store/2syaznc6mbxyfhdds8fdq8svjwp8mx7z-rustup-1.21.1/bin/rustup`, inside `nix-shell -p rustup` I get `/nix/store/35q98pmgsh7h6kh9i0apmgwynyzsgql7-rustup-1.22.1/bin/rustup`. Why are they different?
