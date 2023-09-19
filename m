From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD commands missing, and `/dev/ipts/0` does not exist when building with surface pro kernel
Date: Tue, 19 Sep 2023 05:39:02 +0000
Message-ID: <240612.c1724860180@nixpkgs.nixlore.dev>
In-Reply-To: <240612@nixpkgs.nixlore.dev>
References: <240612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240612#issuecomment-1724860180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normal nixos modules inside nixos-hardware will work but not NIX_PATH entries since we also use it with flakes.
