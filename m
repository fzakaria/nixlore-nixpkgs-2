From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sat, 27 Mar 2021 09:01:19 +0000
Message-ID: <116826.c808695722@nixpkgs.nixlore.dev>
In-Reply-To: <116826@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#issuecomment-808695722
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the point of including `xa & dxa` here?
> Are they dependencies or you are merely including them as a "fat update"?

`xa` is a compile dependency for `libsidplayfp`.

https://github.com/libsidplayfp/libsidplayfp/blob/a3318a4aafe8a56b59404c5f6ffb6844a52314e2/README#L44-L51
> If cloning the bare sources the package need to be bootstrapped
in advance with the autoreconf -i command. This step requires the xa cross-assembler
installed, usually provided by distributions with the xa65 package or available at
http://www.floodgap.com/retrotech/xa/.

I'm including changes for `dxa` because the two packages are closely related.
