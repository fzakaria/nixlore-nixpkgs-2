From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: set static gid for polkituser
Date: Fri, 17 Feb 2023 12:30:56 +0000
Message-ID: <216785.c1434576257@nixpkgs.nixlore.dev>
In-Reply-To: <216785@nixpkgs.nixlore.dev>
References: <216785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216785#issuecomment-1434576257
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed add:
```
      users.groups.polkituser = {
        gid = config.ids.gids.polkituser;
      };
```
