From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: NixOS drun desktop entry paths fixed
Date: Sun, 05 Jul 2020 11:47:39 +0000
Message-ID: <92264.c653878667@nixpkgs.nixlore.dev>
In-Reply-To: <92264@nixpkgs.nixlore.dev>
References: <92264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92264#issuecomment-653878667
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a large patch. What about adding a wrapper which add $NIX_PROFILES to $XDG_DATA_DIRS instead ?
with proper bash-fu it takes one line to pass to wrapProgram with `--run`
