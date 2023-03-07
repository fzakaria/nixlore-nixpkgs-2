From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 10:12:42 +0000
Message-ID: <219906.c1457901991@nixpkgs.nixlore.dev>
In-Reply-To: <219906@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#issuecomment-1457901991
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the services should really have some proper hardening applied (cf `systemd-analyze security`) since they're likely to be juicy targets.

@pennae 
I'm quite new to creating my own systemd services could you elaborate a bit and give some hint's to point me in the right direction to harden the service?

What parameters does `systemd-analyze security` use to calculate those scores?
```
woodpecker-agent.service                   9.2 UNSAFE    😨
woodpecker-server.service                  9.2 UNSAFE    😨
```
