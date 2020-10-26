From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustscan: fix build on darwin, set meta.platforms for maintainer Supersandro2000
Date: Mon, 26 Oct 2020 09:06:28 +0000
Message-ID: <101745.c716413026@nixpkgs.nixlore.dev>
In-Reply-To: <101745@nixpkgs.nixlore.dev>
References: <101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101745#issuecomment-716413026
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want Hydra builds for my maintained packages.

I can't see any of these not being built on hydra.

Most of these look to be go or rust and inherit their platforms from the respective builder, setting `meta.platforms` is redundant.
