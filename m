From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbovnc: init at 2.2.5
Date: Mon, 22 Feb 2021 13:36:53 +0000
Message-ID: <113657.c783379114@nixpkgs.nixlore.dev>
In-Reply-To: <113657@nixpkgs.nixlore.dev>
References: <113657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113657#issuecomment-783379114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wrapProgram $out/bin/vncserver \
>       --prefix PATH : ${stdenv.lib.makeBinPath (with xorg; [ xauth ]) }

stdenv.lib is deprecated. Please use lib instead.
