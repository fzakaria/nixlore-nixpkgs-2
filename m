From: "DalaiLamana" <DalaiLamana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manuskript missing menu entry
Date: Sat, 15 Apr 2023 12:55:51 +0000
Message-ID: <223253.c1509800929@nixpkgs.nixlore.dev>
In-Reply-To: <223253@nixpkgs.nixlore.dev>
References: <223253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223253#issuecomment-1509800929
X-GitHub-Login: DalaiLamana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
I have the same problem. But since I have some spare time I could be maintaining this app. Do you know how to apply or is just by fixing this and doing a PR? (Do not roast me, I have 0 xp dealing with this stuff, gotta start somewhere right?)

Thanks! :D

EDIT: just read the readme of the repo lol, will try to make the desktop entry show
EDIT2: I took a look
So, adding

`mkdir -p $out/share/applications`
`cp resources/ch.theologeek.Manuskript.desktop $out/share/applications/manuskript.desktop`

In installPhase makes the .desktop visible. The only thing is that the icon is not visible, should be easy to solve.
