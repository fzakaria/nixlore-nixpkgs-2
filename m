From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Mon, 27 Jun 2022 22:50:55 +0000
Message-ID: <178667.c1168007444@nixpkgs.nixlore.dev>
In-Reply-To: <178667@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#issuecomment-1168007444
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StarGate01 This is how you would build it, if you're checked out on your branch of nixpkgs `NIXPKGS_ALLOW_UNFREE=1 nix-build -E '(import ./. {}).segger-jlink.override { acceptLicense = true; }'`
