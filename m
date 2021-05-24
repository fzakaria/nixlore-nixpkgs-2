From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 24 May 2021 15:21:53 +0000
Message-ID: <124261.c847117391@nixpkgs.nixlore.dev>
In-Reply-To: <124261@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#issuecomment-847117391
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Synthetica9 Can you point me in the right direction on where to set this in the test runner? I really have no idea where to look. Edit: Do I just add it to build-vms.nix into buildVm?

I think adding a new module to baseModules where you override the default _should_ work, but I haven't tested that.
