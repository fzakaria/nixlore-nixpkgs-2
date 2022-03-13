From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDunePackage: Use dune 2 by default
Date: Sun, 13 Mar 2022 06:42:33 +0000
Message-ID: <163766.c1066037900@nixpkgs.nixlore.dev>
In-Reply-To: <163766@nixpkgs.nixlore.dev>
References: <163766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163766#issuecomment-1066037900
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the `useDune1` attribute is a wrong idea. Also there is no need to *remove* the `useDune2 = true;` that are already there.
