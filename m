From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-curses doesn't provide `pinentry-curses` in PATH, when installed with nix-env
Date: Sun, 22 Nov 2020 11:07:33 +0000
Message-ID: <95777.c731730862@nixpkgs.nixlore.dev>
In-Reply-To: <95777@nixpkgs.nixlore.dev>
References: <95777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95777#issuecomment-731730862
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained by @doronbehar, the issue here is `nix-env -iA` not properly installing things from different outputs: https://github.com/NixOS/nix/issues/3538
