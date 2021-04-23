From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot find ipset binary
Date: Fri, 23 Apr 2021 15:11:19 +0000
Message-ID: <120338.c825725533@nixpkgs.nixlore.dev>
In-Reply-To: <120338@nixpkgs.nixlore.dev>
References: <120338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120338#issuecomment-825725533
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw adding ipset to the fail2ban service path in configuration.nix seems sufficient to get this to work.
