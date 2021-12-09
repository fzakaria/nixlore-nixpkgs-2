From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both latest version and LTS version of QGis
Date: Thu, 09 Dec 2021 22:05:38 +0000
Message-ID: <148213.c990327595@nixpkgs.nixlore.dev>
In-Reply-To: <148213@nixpkgs.nixlore.dev>
References: <148213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148213#issuecomment-990327595
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the wrapper to be applied in the unwrapped.nix script but didn't make the qtlocation change as I couldn't get that to work. The `pyqt_with_location` follows the pattern for the other optional arguments (which is why I did it in the first place).
