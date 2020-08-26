From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow: 1.15.2 Fix
Date: Wed, 26 Aug 2020 04:58:26 +0000
Message-ID: <96273.c680627803@nixpkgs.nixlore.dev>
In-Reply-To: <96273@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273#issuecomment-680627803
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you leave the breaking of compatibility (i.e. removing TF1) after 20.09 is released.

The build has been broken for ~1.5 month, so I am not sure what value providing the Tensorflow 1 derivation as-is has (I propose to mark it broken now, see #96288 ). Also NixOS 20.03 also has Tensorflow 1.15.2 and it builds succesfully:

https://hydra.nixos.org/build/125031248

So people who need it, but do not want to maintain their own Tensorflow 1 derivation can always compose a Python environment from release-20.03.
