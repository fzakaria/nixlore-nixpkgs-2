From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic: 2.2.6 -> 2.4.0
Date: Sat, 20 Aug 2022 17:14:46 +0000
Message-ID: <179608.c1221370079@nixpkgs.nixlore.dev>
In-Reply-To: <179608@nixpkgs.nixlore.dev>
References: <179608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179608#issuecomment-1221370079
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Birdthatcantfly, mi bedaŭras la malfrua respondo, mi tute forgesis respondi ĉi tiu PR. Mi respondos en la angla:

Unfortunately, I have sold my gaming device a few months ago and my current computer is not capable of running games at all, so I can only test the software functioning, but not gaming.

Also, there is something to consider on this PR, which is that `legendary` and `gogdl` are already inside the `asar` file from Heroic (they won't work). As it is not possible to modify much of the AppImage contents AFAIK, I packaged it on NUR but picking the DEB instead (where you have more flexibility to handle the content of the environment it will generate). I can send those changes if you want.

**UPDATE:** Based on [aidalgol's comment](https://github.com/NixOS/nixpkgs/issues/171077#issuecomment-1220261317), there is a tar on the Heroic releases. I will try to repackage it using the tar instead and name it as `heroic-unwrapped`.
