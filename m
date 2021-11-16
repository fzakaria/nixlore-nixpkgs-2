From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Tue, 16 Nov 2021 17:04:19 +0000
Message-ID: <137028.c970476722@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-970476722
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think ?

@symphorien I like the `/run/opengl-driver`-like approach more since it depends on more concrete SANE behavior, my only concern is polluting `/run` but I don't know enough to know whether that's actually a problem.

p.s. will add release notes to TODO
