From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME Combination of rate limit and "account not registered"
Date: Sun, 31 Jan 2021 01:21:42 +0000
Message-ID: <106565.c770308927@nixpkgs.nixlore.dev>
In-Reply-To: <106565@nixpkgs.nixlore.dev>
References: <106565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106565#issuecomment-770308927
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kept getting “Account acme@xxx is not registered. Use 'run' to register a new account.” on `nixos-rebuild switch` even on e5ce05c, which includes #106857. I managed to fix it by removing `/var/lib/acme/.lego/accounts`.
