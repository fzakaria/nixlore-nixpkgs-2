From: "stiglers-eponym" <stiglers-eponym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beamerpresenter embeds store paths in ~/.config and fails when they are gc-ed
Date: Mon, 03 Oct 2022 09:20:16 +0000
Message-ID: <194116.c1265164238@nixpkgs.nixlore.dev>
In-Reply-To: <194116@nixpkgs.nixlore.dev>
References: <194116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194116#issuecomment-1265164238
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed this upstream, see #194203:
* these paths are now commented out in the config file by default
* invalid paths are removed from the config file when running BeamerPresenter
