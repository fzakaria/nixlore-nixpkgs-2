From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustscan: fix build on darwin, set meta.platforms for maintainer Supersandro2000
Date: Mon, 26 Oct 2020 09:32:28 +0000
Message-ID: <101745.c716426921@nixpkgs.nixlore.dev>
In-Reply-To: <101745@nixpkgs.nixlore.dev>
References: <101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101745#issuecomment-716426921
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Thank you, that makes sense. So you only need the explicit platforms.all when it's a toplevel package?
