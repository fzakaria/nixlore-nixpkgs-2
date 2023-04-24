From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Mon, 24 Apr 2023 06:45:01 +0000
Message-ID: <227916.c1519478053@nixpkgs.nixlore.dev>
In-Reply-To: <227916@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#issuecomment-1519478053
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice. Extractig frontend from amd64 package seems a little hacky,
but I didn't find a better way as well...
(maybe we should request including a pre-built frontend as a separate artifact in the upstream releases?)

I have implemented a basic [nixos module](https://github.com/LongerHV/nixos-configuration/blob/4879a6ca598bcba8e4aa8cd088ef7ec6e25a637b/modules/nixos/lldap.nix) for lldap for my own use, so maybe we can add it together with the package?
