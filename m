From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many font derivations broken due to fetchzip interface change
Date: Wed, 07 Dec 2022 09:36:33 +0000
Message-ID: <204925.c1340657710@nixpkgs.nixlore.dev>
In-Reply-To: <204925@nixpkgs.nixlore.dev>
References: <204925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204925#issuecomment-1340657710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkDerivation` has the slight disadvantage of getting rebuilt on every stdenv change (which is roughly every other week on master/unstable).  Though yes, the rebuilds will be cheap on CPU at least, so if the data (fonts) are relatively small...
