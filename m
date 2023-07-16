From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.nixprofie` should be `~/.local/state/nix/profile` when `nix.settings.use-xdg-base-directories = true;`
Date: Sun, 16 Jul 2023 19:15:49 +0000
Message-ID: <243826.c1637167327@nixpkgs.nixlore.dev>
In-Reply-To: <243826@nixpkgs.nixlore.dev>
References: <243826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243826#issuecomment-1637167327
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be `$XDG_STATE_HOME`, if it exists.
