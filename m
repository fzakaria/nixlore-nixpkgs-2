From: "pgwipeout" <pgwipeout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirtd: In RockPro64 enabling Libvirtd triggers kernel panic on boot
Date: Wed, 09 Sep 2020 14:42:03 +0000
Message-ID: <97544.c689608389@nixpkgs.nixlore.dev>
In-Reply-To: <97544@nixpkgs.nixlore.dev>
References: <97544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97544#issuecomment-689608389
X-GitHub-Login: pgwipeout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this should be fixed by this patch for dmidecode: 
http://git.savannah.gnu.org/cgit/dmidecode.git/commit/?id=e12ec26e19e02281d3e7258c3aabb88a5cf5ec1d

It is listed as a recommended patch for v3.2, which needs to be applied to the base package.
