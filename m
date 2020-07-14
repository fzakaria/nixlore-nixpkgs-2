From: "saengowp" <saengowp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave fails to commit changes to dconf
Date: Tue, 14 Jul 2020 16:55:34 +0000
Message-ID: <92319.c658294464@nixpkgs.nixlore.dev>
In-Reply-To: <92319@nixpkgs.nixlore.dev>
References: <92319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92319#issuecomment-658294464
X-GitHub-Login: saengowp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Does installing `dconf` solve your problem?

```bash
nix-env -iA nixos.gnome3.dconf
```
