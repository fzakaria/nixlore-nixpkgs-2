From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nftables: add redirect for /etc/hosts to checkRuleset
Date: Thu, 06 Jul 2023 22:10:05 +0000
Message-ID: <241680.c1624375096@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680#issuecomment-1624375096
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /etc/services should redirect to environment.etc.services.source because that can also be overridden 

Makes sense, but are those `environment.etc.*` always defined? Otherwise `pkgs.iana-etc` should be set as a default here.
