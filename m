From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "wayland: mark as broken on darwin""
Date: Mon, 06 Feb 2023 09:10:44 +0000
Message-ID: <214895.c1418746149@nixpkgs.nixlore.dev>
In-Reply-To: <214895@nixpkgs.nixlore.dev>
References: <214895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214895#issuecomment-1418746149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm also happy to go through and fix any incorrect occurrences on `wayland.meta.platforms` or similar — there seem to be a few but not that many.  But I'd leave it for a few days, because I'm about to PR full FreeBSD support for our Wayland package, including the libraries, and that'll make it easier to test what the actually supported platforms for each compositor are: just Linux, or Linux+FreeBSD.)
