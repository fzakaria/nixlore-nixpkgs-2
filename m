From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add option for extra python packages
Date: Mon, 03 May 2021 20:50:40 +0000
Message-ID: <100565.c831525518@nixpkgs.nixlore.dev>
In-Reply-To: <100565@nixpkgs.nixlore.dev>
References: <100565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100565#issuecomment-831525518
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently stuck getting it to find GTK3, though

Updated the gist to use tkinter: https://gist.github.com/raboof/bb744b45eb01443cd155956124a6e83d

This shows this approach can work: with this `shell.nix` I can use the textext extension in Inkscape. It needs some work, for example to make sure texlive it properly recognized as a runtime dependency, but I think this is the direction to go in.
