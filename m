From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS Client VPN for Linux
Date: Mon, 22 Apr 2024 16:08:56 +0000
Message-ID: <128022.c2070058268@nixpkgs.nixlore.dev>
In-Reply-To: <128022@nixpkgs.nixlore.dev>
References: <128022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128022#issuecomment-2070058268
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danwdart If you use a flake for your system configuration, you can just set it up in your `flake.nix` and import it into your systemPackages. You can check how I do it here: https://github.com/danilevy1212/nixos/blob/main/flake.nix#L17 , https://github.com/danilevy1212/nixos/blob/main/flake.nix#L119
