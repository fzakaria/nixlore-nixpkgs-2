From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: init at 1.0.0
Date: Tue, 04 Aug 2020 14:47:27 +0000
Message-ID: <94625.c668641058@nixpkgs.nixlore.dev>
In-Reply-To: <94625@nixpkgs.nixlore.dev>
References: <94625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94625#issuecomment-668641058
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added `meta.broken = stdenv.isDarwin;` for now. 

I think you want to set `platforms = platforms.linux` instead?
