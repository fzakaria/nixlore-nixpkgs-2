From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix cross compilation
Date: Fri, 19 Mar 2021 12:30:24 +0000
Message-ID: <112695.c802800134@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695#issuecomment-802800134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something broken in gtk-doc on staging

It executes the python for the target platform on the build platform.

> Or my own patches to asciidoc make the difference, that's also possible.

That shouldn't make any difference because the error is in gtk-doc.


I think we need to tell gtk-doc to use the python of the build platform with some flag but I am unsure how and which. @jtojnar can you help?
