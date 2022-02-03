From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Thu, 03 Feb 2022 09:40:53 +0000
Message-ID: <157962.c1028790396@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#issuecomment-1028790396
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code works well with `nixpkgs.url = "github:nixos/nixpkgs/nixos-21.05"` and `nixos-21.11` in my `flake.nix` but not with `nixos-unstable`. 

It was due to recent change in `linux-pam` (#153104). Many other applications were affected by the change. I've checked that `chrome-remote-desktop` works normally with the fix #156974.
