From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: disable gdk-pixbuf thumbnailer when cross-compiling
Date: Wed, 23 Aug 2023 05:32:32 +0000
Message-ID: <250813.c1689306749@nixpkgs.nixlore.dev>
In-Reply-To: <250813@nixpkgs.nixlore.dev>
References: <250813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250813#issuecomment-1689306749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be super cute if, when cross-compiling, we dropped in a shell script where the thumbnailer ought to be, which `echo`ed that link and then did an `exit 1`.

But maybe that's *too* cute.
