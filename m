From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 03 Jul 2023 15:43:44 +0000
Message-ID: <238777.c1618724439@nixpkgs.nixlore.dev>
In-Reply-To: <238777@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#issuecomment-1618724439
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though this won't eval currently @ORichterSec 
```

       error: undefined variable 'kernel'

       at /home/raito/.cache/nixpkgs-review/pr-238777-1/nixpkgs/nixos/modules/services/security/esdm.nix:137:34:

          136|   meta.maintainers = with lib.maintainers; [ orichter thillux ];
          137|   meta.broken = lib.versionOlder kernel.version "6.3";
             |                                  ^
 ```
