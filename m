From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python sysconfig gets confused with various pythons on shell, breaking some installs
Date: Thu, 07 Apr 2022 18:25:47 +0000
Message-ID: <167695.c1092068691@nixpkgs.nixlore.dev>
In-Reply-To: <167695@nixpkgs.nixlore.dev>
References: <167695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167695#issuecomment-1092068691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` gives a development environment which is similar to a build environment and therefore sets environment variables. Using multiple interpreters in a build is not supported. You really should not be using `nix-shell` in this way.
