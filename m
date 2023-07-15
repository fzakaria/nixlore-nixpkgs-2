From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 20:26:56 +0000
Message-ID: <243673.c1636879984@nixpkgs.nixlore.dev>
In-Reply-To: <243673@nixpkgs.nixlore.dev>
References: <243673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243673#issuecomment-1636879984
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the hash of the git seems to be changed

This is because we changed the sparseCheckout parameter. You can test this locally with `nix build -f . linuxPackages.trelay.src -vL --rebuild`
