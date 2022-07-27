From: "sebastiant" <sebastiant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Docker host when firewall enabled
Date: Wed, 27 Jul 2022 10:01:34 +0000
Message-ID: <141377.c1196524291@nixpkgs.nixlore.dev>
In-Reply-To: <141377@nixpkgs.nixlore.dev>
References: <141377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141377#issuecomment-1196524291
X-GitHub-Login: sebastiant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you confirm that
`networking.firewall.trustedInterfaces = [ "docker0" ];`
still does not work? I am unable to reproduce the problem
