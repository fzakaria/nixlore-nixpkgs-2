From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix build on darwin
Date: Sun, 21 Jun 2020 01:00:10 +0000
Message-ID: <91198.c647063564@nixpkgs.nixlore.dev>
In-Reply-To: <91198@nixpkgs.nixlore.dev>
References: <91198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91198#issuecomment-647063564
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no worries :)

>Maybe we could sed that flag into the Makefile, so there aren't two compilations happening?

Thanks, this seems a better solution. 
I manually installed Alacritty.app because modifying the Makefile would get cumbersome
