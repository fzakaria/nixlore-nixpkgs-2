From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/guix: init at 1.3.0
Date: Sat, 07 Oct 2023 20:44:22 +0000
Message-ID: <150130.c1751814319@nixpkgs.nixlore.dev>
In-Reply-To: <150130@nixpkgs.nixlore.dev>
References: <150130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150130#issuecomment-1751814319
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mohe2015 how might one ensure such guix-installed binaries are added to the `PATH` tho?

I don't remember and I also don't fully understand what you mean but I think the last line in my comment
```bash
export PATH="/var/guix/profiles/per-user/root/current-guix/bin:$PATH"
```
would do that.
