From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot find ipset binary
Date: Fri, 23 Apr 2021 14:08:27 +0000
Message-ID: <120338.c825684875@nixpkgs.nixlore.dev>
In-Reply-To: <120338@nixpkgs.nixlore.dev>
References: <120338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120338#issuecomment-825684875
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fail2ban derivation doesn't bring in ipset, it's also going to need some patching of the fail2ban conf files. Need to research if ipset protocol 6 is availble in nixpkgs, ipset v4 does seem to exist.
