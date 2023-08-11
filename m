From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: 25.6.2 -> 26.1.2
Date: Fri, 11 Aug 2023 00:29:52 +0000
Message-ID: <248321.c1674085497@nixpkgs.nixlore.dev>
In-Reply-To: <248321@nixpkgs.nixlore.dev>
References: <248321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248321#issuecomment-1674085497
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating the package!

The beta/development/canary version is using a different namespace, so it does not use the existing data (login, installed games).

stable: `/home/davidak/.config/itch/`
canary: `/home/davidak/.config/kitch/`

That is by design: https://github.com/itchio/itch/issues/1906

So it seem better to create a new package for the canary version to not confuse users.

kitch is the official name: https://itchio.itch.io/kitch which is also used by AUR.

Mention the different location in the package description. Otherwiese the meta from the stable package can be used.

Program works fine. Tested with games:

- https://cybereality.itch.io/ella-a-study-in-realism
- https://echo-heo.itch.io/placeholdername
