From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update step certificates and cli
Date: Wed, 26 May 2021 07:13:23 +0000
Message-ID: <124347.c848527416@nixpkgs.nixlore.dev>
In-Reply-To: <124347@nixpkgs.nixlore.dev>
References: <124347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124347#issuecomment-848527416
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

step-cli is using buildGoModule. step-ca is tested with Go 1.16 so it could be compiled by buildGoModule as well.
If both are installed on the same machine, only one go derivation will be needed.
