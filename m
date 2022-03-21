From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Mon, 21 Mar 2022 16:35:12 +0000
Message-ID: <155044.c1074132572@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1074132572
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's not optimal. At the moment I can't dig into that code base to prepare a patch. For the moment I'll stick with the workaround that I described earlier.

I would like to ask a couple of questions to improve my NixOS understanding:
Is it correct that the intended purpose of  `programs.xwayland.package` (and in general the `programs.xxx.package`) is to replace the `xwayland` attribute on NixOS systems?
Assuming this is true, what is preventing the fix point `xwayland` attribute to propagate down to the `gdm` package? In other words, why is this not happening?
