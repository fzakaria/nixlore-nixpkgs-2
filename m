From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python sysconfig gets confused with various pythons on shell, breaking some installs
Date: Fri, 08 Apr 2022 07:51:16 +0000
Message-ID: <167695.c1092558566@nixpkgs.nixlore.dev>
In-Reply-To: <167695@nixpkgs.nixlore.dev>
References: <167695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167695#issuecomment-1092558566
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better use `nix shell` instead which doesn't run any setup hooks. Alternatively, you can put them in a `buildEnv` which, if I recall correctly, doesn't link the setup hooks so you don't have the issue either.
