From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Wed, 02 Feb 2022 21:23:47 +0000
Message-ID: <157197.c1028370926@nixpkgs.nixlore.dev>
In-Reply-To: <157197@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#issuecomment-1028370926
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the build output depends on the compiler (you can check with `nix-store --query --references ./result`) so could you remove them with `remove-references-to` ? (random example https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/gnuradio/shared.nix#L87 )
