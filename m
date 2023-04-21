From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lhs2tex: Build user's guide
Date: Fri, 21 Apr 2023 08:43:20 +0000
Message-ID: <227408.c1517486824@nixpkgs.nixlore.dev>
In-Reply-To: <227408@nixpkgs.nixlore.dev>
References: <227408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227408#issuecomment-1517486824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`texlive.combined.scheme-full` is a huge sledgehammer, so I'd really prefer to avoid pulling that as a dependency.  Perhaps it won't be hard to slim down to a tiny fraction, e.g. start with `scheme-basic` and repeat adding whatever missing packages.  Docs: https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-user-guide
