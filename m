From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Fri, 18 Nov 2022 07:22:31 +0000
Message-ID: <192447.c1319638188@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1319638188
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could control make and ninja with a central jobserver as following working proof of concept shows:
- https://github.com/NixOS/nixpkgs/pull/143820
