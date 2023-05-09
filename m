From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Tue, 09 May 2023 18:56:38 +0000
Message-ID: <230895.c1540727748@nixpkgs.nixlore.dev>
In-Reply-To: <230895@nixpkgs.nixlore.dev>
References: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895#issuecomment-1540727748
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had this problem too. Running `fc-cache -f` fixed it. Rebooting did not.
