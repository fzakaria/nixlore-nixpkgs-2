From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/update.nix does not work with some packages
Date: Fri, 21 Oct 2022 20:06:23 +0000
Message-ID: <112583.c1287386613@nixpkgs.nixlore.dev>
In-Reply-To: <112583@nixpkgs.nixlore.dev>
References: <112583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112583#issuecomment-1287386613
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this problem myself while adding `updateScript` attrs to packages I maintain

I can confirm that #160453 fixes the issue for me, so are there any concerns preventing that PR from being merged @jtojnar?
