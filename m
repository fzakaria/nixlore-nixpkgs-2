From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Mon, 17 Jul 2023 21:22:15 +0000
Message-ID: <241762.c1638901089@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#issuecomment-1638901089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this makes sense in theory but for Nix, we probably care about build closure, so it will likely need more work.

this is only about runtime closure.

> Do you have numbers on the runtime closure reduction?

```
 ➜ nix path-info -Sh ./result*
/nix/store/0qv89sww54rylfbfpr61q5hwqrl80hay-networkmanager-1.42.6        468.6M
/nix/store/5qaad13xxnx7md81mmqfx4ib2q8gqsy9-networkmanager-1.42.6        203.3M
/nix/store/dahjw7k8qbvwi2b073wk1ni5vh38qpi6-networkmanager-1.42.6-man    201.1K
/nix/store/rmiadcs6syal240da2rzn6fhwfwbxkc4-networkmanager-1.42.6-man    201.1K
```

> Why are you using separate flag for plug-ins?

🤷🏼 removed it again
