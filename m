From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / Can't launch Dota 2
Date: Mon, 07 Aug 2023 17:38:46 +0000
Message-ID: <229284.c1668315935@nixpkgs.nixlore.dev>
In-Reply-To: <229284@nixpkgs.nixlore.dev>
References: <229284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229284#issuecomment-1668315935
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `amdvlk` in `hardware.opengl.extraPackages`? If so, try removing it.
