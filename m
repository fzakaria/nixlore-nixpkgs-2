From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solanum: use older autoreconfHook & support parallel building
Date: Thu, 07 Jan 2021 08:18:39 +0000
Message-ID: <108330.c755961216@nixpkgs.nixlore.dev>
In-Reply-To: <108330@nixpkgs.nixlore.dev>
References: <108330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108330#issuecomment-755961216
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case it probably makes more sense to just explicitly "import" it
in the derivation as that will handle the buildPackages stuff
automatically?

Splicing does not happen for explicitly passed in parameters (hence bf46afde6b22942ea605983f66ee23038986ba07). Or do you mean passing in the `buildPackages` set?
