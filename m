From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: Update for GNOME 44
Date: Wed, 12 Apr 2023 21:12:04 +0000
Message-ID: <225381.c1505954382@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381#issuecomment-1505954382
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why keep `gnome41Extensions` if it's not part of `gnomeExtensions`? Because how it is now, we still support 4 versions you just need to add them through `gnome41Extensions.*`
