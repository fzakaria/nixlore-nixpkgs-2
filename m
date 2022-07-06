From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Wed, 06 Jul 2022 16:19:54 +0000
Message-ID: <178667.c1176422515@nixpkgs.nixlore.dev>
In-Reply-To: <178667@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#issuecomment-1176422515
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Since this is a closed-source binary package, no other option is available.

The only alternative would be to use the included Qt4 libraries instead of linking to the nixpkgs provided ones. That would require some patching of the included libraries though I assume.
