From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Mon, 27 Jun 2022 00:09:18 +0000
Message-ID: <178667.c1166689098@nixpkgs.nixlore.dev>
In-Reply-To: <178667@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#issuecomment-1166689098
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-build -A 

I have confirmed that loading and building the package via my configuration.nix works, however I am unsure on how to build the package specifically on the commandline using `nix-build`. I need to specify `nixpkgs.config.segger-jlink.acceptLicense = true`, but my tests using `--option` or `--attr` were unsuccessful. How do other packages with `acceptLicense` handle this?
