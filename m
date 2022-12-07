From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many font derivations broken due to fetchzip interface change
Date: Wed, 07 Dec 2022 14:20:56 +0000
Message-ID: <204925.c1341038244@nixpkgs.nixlore.dev>
In-Reply-To: <204925@nixpkgs.nixlore.dev>
References: <204925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204925#issuecomment-1341038244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also using a derivation just to copy files from $src to $out is a bit wasteful since an extra derivation is cheap but not free and this adds up.
