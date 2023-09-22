From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `blackbox-terminal` is using way too much memory
Date: Fri, 22 Sep 2023 22:58:02 +0000
Message-ID: <256721.c1732109813@nixpkgs.nixlore.dev>
In-Reply-To: <256721@nixpkgs.nixlore.dev>
References: <256721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256721#issuecomment-1732109813
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the problem https://gitlab.gnome.org/raggesilver/blackbox/-/issues/312

About the Sixel support it's not enabled because the VTE compiled in Nixpkgs isn't compiled with sixel support (it's  experimental).
