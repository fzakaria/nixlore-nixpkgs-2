From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `netlify-cli` build
Date: Fri, 15 Oct 2021 09:28:35 +0000
Message-ID: <141682.c944144612@nixpkgs.nixlore.dev>
In-Reply-To: <141682@nixpkgs.nixlore.dev>
References: <141682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141682#issuecomment-944144612
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Lucus16 is it ok to keep you in the maintainer list for the netlify fork of `esbuild`?

I'd rather not, I get enough emails from esbuild patch updates as it is.

I don't think esbuild was broken but rather that automatic updates wouldn't know to update the modsha for esbuild-netlify, causing it to break on some updates. This seems like the right solution.
