From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Make dolphin/dolphin-plugins, more, optional
Date: Thu, 02 Mar 2023 01:24:17 +0000
Message-ID: <218994.c1451137524@nixpkgs.nixlore.dev>
In-Reply-To: <218994@nixpkgs.nixlore.dev>
References: <218994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218994#issuecomment-1451137524
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we add more thinks to the optionalPackages list, I think we should also update the nixos option description with something along the lines of: "while your desktop probably will not break if you start removing optional packages, please note that the vast majority of users across distributions will be running KDE *with* these packages installed and as such you may discover breakage simply from a lack of testing"
