From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synapse will not start if services.matrix-synapse.settings.trusted_key_servers does not specify verify_keys
Date: Fri, 11 Mar 2022 13:15:32 +0000
Message-ID: <163669.c1065103591@nixpkgs.nixlore.dev>
In-Reply-To: <163669@nixpkgs.nixlore.dev>
References: <163669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163669#issuecomment-1065103591
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We set a sane default in the module, so not overwriting it will work.

https://github.com/NixOS/nixpkgs/blob/cfdda97302f20c64d0f1055c40ebf4e9724fa137/nixos/modules/services/matrix/matrix-synapse.nix#L657-L662

We could in theory add an assertion for that, but I lack the motivation for that corner case.
