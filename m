From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 12:14:22 +0000
Message-ID: <160346.c1798385817@nixpkgs.nixlore.dev>
In-Reply-To: <160346@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#issuecomment-1798385817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package sets for components and lovelace modules need to go into `pkgs/top-level/all-packages.nix`, so they get picked up by hydra or nixpkgs-review.
