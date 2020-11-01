From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [unityhub] Failed to initialize Unity graphics
Date: Sun, 01 Nov 2020 17:07:58 +0000
Message-ID: <102307.c720120186@nixpkgs.nixlore.dev>
In-Reply-To: <102307@nixpkgs.nixlore.dev>
References: <102307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102307#issuecomment-720120186
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 thanks for the tip, it was not installed via nix-env, but I removed from my config, ran a `nix-collect-garbage -d` and installed again in `configuration.nix` and it didn't work :/
This is my config: https://github.com/ericdallo/dotfiles/blob/master/nix/configurations/desktop.nix#L38
