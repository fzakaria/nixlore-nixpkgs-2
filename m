From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R is broken on darwin
Date: Mon, 15 Nov 2021 13:16:34 +0000
Message-ID: <146131.c968900828@nixpkgs.nixlore.dev>
In-Reply-To: <146131@nixpkgs.nixlore.dev>
References: <146131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146131#issuecomment-968900828
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the tests with TCL/TK hang:
```
Testing examples for package ‘tcltk’
building of '/nix/store/p0wkhl0l89y5g2qwp43a6dpxq15vwvig-R-4.1.1' timed out after 7200 seconds of silence
```
