From: "gabriel-doriath-dohler" <gabriel-doriath-dohler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mchprs: init at 0.4.1, nixos/mchprs: init module
Date: Sun, 02 Jul 2023 21:01:35 +0000
Message-ID: <240913.c1616817675@nixpkgs.nixlore.dev>
In-Reply-To: <240913@nixpkgs.nixlore.dev>
References: <240913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240913#issuecomment-1616817675
X-GitHub-Login: gabriel-doriath-dohler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested basic functionality on x86_64-linux.
No options for luckperms are provided. It could be a good idea to handle the password for the luckperms DB.
NixOS tests are difficult because no equivalent of mcrcon exist for MCHPRS.
The module contains many options, but they are required for starting the service.
Maybe further hardening is possible? Idk.
