From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stellarium: 1.0 -> 1.1
Date: Sat, 05 Nov 2022 13:40:24 +0000
Message-ID: <199530.c1304548818@nixpkgs.nixlore.dev>
In-Reply-To: <199530@nixpkgs.nixlore.dev>
References: <199530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199530#issuecomment-1304548818
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is related to packaging or an upstream bug.

Resolved by patching qtbase to load tzdata from the correct location (we did the same for qt5)
