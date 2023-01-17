From: "goodlyrottenapple" <goodlyrottenapple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 17 Jan 2023 16:08:36 +0000
Message-ID: <193336.c1385660473@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#issuecomment-1385660473
X-GitHub-Login: goodlyrottenapple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah, I had to also add this to my `nix.conf`:
> 
> ```
> extra-system-features = hvf
> ```

Ah thanks so much! I did try this before, but the option was being ignored when put in `~/.config/nix/nix.conf`. After I moved it to `/etc/nix/nix.conf`, it built successfully.
