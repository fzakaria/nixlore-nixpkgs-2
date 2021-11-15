From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R is broken on darwin
Date: Mon, 15 Nov 2021 13:46:28 +0000
Message-ID: <146131.c968925855@nixpkgs.nixlore.dev>
In-Reply-To: <146131@nixpkgs.nixlore.dev>
References: <146131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146131#issuecomment-968925855
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I've found (on linux!) is that if the packages tctk/tcltk2, and their downstreams are not provided with an X server (xvfb via xvfbrun), they will run into an endless loop in tcl code.
