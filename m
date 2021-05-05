From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/monero: add dataDir option
Date: Wed, 05 May 2021 11:23:42 +0000
Message-ID: <121746.c832611896@nixpkgs.nixlore.dev>
In-Reply-To: <121746@nixpkgs.nixlore.dev>
References: <121746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121746#issuecomment-832611896
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I would suppose so. I did however build my entire system flake from this branch and it works just fine.

Replacing

```diff
- uid  = config.ids.uids.monero;
+ isSystemUser = true;
```

before a rebuild also seems to work fine.

Is there anything that should be done regarding the GID and UID in `/nixos/modules/misc/ids.nix`?
