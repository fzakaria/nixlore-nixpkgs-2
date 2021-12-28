From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 18:20:10 +0000
Message-ID: <152443.c1002227971@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#issuecomment-1002227971
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though most users probably don't care and shouldn't need to know about key management protocols (as explicited by the original issue reporter).

Then they should probably use a frontend (like NM) that takes care of that abstraction for them.


> If we decide to officially drop support for old hardware by requiring PMF by default, that's fine I guess. 

It is not NixOS requiring PMF by default, it's access points and WPA3s mandatory requirement for it.

> However, I don't think expecting users to configure these details is a good idea.

The `wpa_supplicant` is a low level interface to configuring WLAN connections, so I do think that it can be expected, since the errors stems from our misleading default.
