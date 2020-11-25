From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvisvgm 2.10.1
Date: Wed, 25 Nov 2020 03:49:22 +0000
Message-ID: <104847.c733445591@nixpkgs.nixlore.dev>
In-Reply-To: <104847@nixpkgs.nixlore.dev>
References: <104847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104847#issuecomment-733445591
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I knew I forgot something! :smile: 

I'm using emacs + org-mode, and am using the =unicode-math= package with =stix2-otf= along with lualatex. In order to preview equations, the pipeline goes
> emacs makes a standalone document for compiling -> dvilualatex -> dvisvgm -> emacs loads resulting svg

/However/, =dvisvgm= 2.9.1 doesn't understand the extended font data that lualatex emits (see the comments in https://tex.stackexchange.com/questions/537281/using-opentype-font-with-dvilualatex-and-dvisvgm), and so produces corrupt output images. This was fixed in 2.10.1, which was recently released and pushed to CTAN.
