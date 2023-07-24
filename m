From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Steam Proton games default back to the old xcursor
Date: Mon, 24 Jul 2023 20:07:48 +0000
Message-ID: <245234.c1648533801@nixpkgs.nixlore.dev>
In-Reply-To: <245234@nixpkgs.nixlore.dev>
References: <245234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245234#issuecomment-1648533801
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be due to XCURSOR_PATH not being usable with the pressure-vessel env; NixOS, not using the standard paths, is probably causing pressure-vessel to not mount them in.

What's XCURSOR_PATH set to? Can you enter a pressure-vessel shell and look at it there too, and see if the paths are mounted in?
