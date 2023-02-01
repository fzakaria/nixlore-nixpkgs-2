From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Wed, 01 Feb 2023 16:46:32 +0000
Message-ID: <99301.c1412375817@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-1412375817
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I had rustup installed through `nix-env` in addition to `systemPackages`. Removing the first one fixed to problem.
