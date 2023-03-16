From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build dri for arm
Date: Thu, 16 Mar 2023 09:22:24 +0000
Message-ID: <221290.c1471586110@nixpkgs.nixlore.dev>
In-Reply-To: <221290@nixpkgs.nixlore.dev>
References: <221290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221290#issuecomment-1471586110
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither `isAarch` or `isArm` are available trough stdenv (https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/stdenv/generic/default.nix#L151) to be consistent with previously used code. And as far I can see the mentioned `isArm` is not part of the stating code base (might be already gone).
