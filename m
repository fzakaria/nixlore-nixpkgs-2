From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Fri, 27 May 2022 23:09:30 +0000
Message-ID: <122472.c1140094958@nixpkgs.nixlore.dev>
In-Reply-To: <122472@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#issuecomment-1140094958
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen I'd wager that setting `TCLLIBPATH` to `"${pkgs.tk}/${pkgs.tk.libdir}"` would allow `tclsh` to find it. Unfortunately, I can't easily confirm whether or not that will fix the problem you're seeing: after adding the snippet you provided to `perl-packages`, I'm not able to build `perlPackages.Tcl` successfully on my NixOS box.
