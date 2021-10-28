From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to fetch Rust/Cargo dependencies through TLS-intercepting proxy
Date: Thu, 28 Oct 2021 19:45:00 +0000
Message-ID: <89526.c954147618@nixpkgs.nixlore.dev>
In-Reply-To: <89526@nixpkgs.nixlore.dev>
References: <89526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89526#issuecomment-954147618
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@efx is there any chance to override just the `cargo` rust is using for fetching packages with a provided `cacert` package?

Today i tried to install https://github.com/Mic92/nur-packages/blob/master/pkgs/vaultwarden_ldap/default.nix behind the intercepting proxy
