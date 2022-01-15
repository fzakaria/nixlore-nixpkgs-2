From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] sconsPackages.*: use python3
Date: Sat, 15 Jan 2022 15:17:45 +0000
Message-ID: <155025.c1013698965@nixpkgs.nixlore.dev>
In-Reply-To: <155025@nixpkgs.nixlore.dev>
References: <155025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155025#issuecomment-1013698965
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`scons_latest` uses python3, however, mongodb < 4.2 cannot use the newer python3 version. mongodb should start pointing to a newer version.
