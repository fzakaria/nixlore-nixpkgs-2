From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reduce pam files rebuilds on updates
Date: Fri, 20 Aug 2021 21:44:37 +0000
Message-ID: <133014.c902973678@nixpkgs.nixlore.dev>
In-Reply-To: <133014@nixpkgs.nixlore.dev>
References: <133014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133014#issuecomment-902973678
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the package to `environment.systemPackages` actually caused an infinite recursion in gnome. Fixed this by switching back to `etc.environment`.
