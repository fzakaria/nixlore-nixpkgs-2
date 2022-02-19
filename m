From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.52.5 -> 2.52.6
Date: Sat, 19 Feb 2022 06:08:05 +0000
Message-ID: <160838.r887894204@nixpkgs.nixlore.dev>
In-Reply-To: <160838@nixpkgs.nixlore.dev>
References: <160838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160838#pullrequestreview-887894204
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.52/librsvg-2.52.6.news)

> Version 2.52.6
> ==============
>
> Backport a fix from the main branch:
>
> - #599 <https://gitlab.gnome.org/GNOME/librsvg/issues/599> - Fix incorrect text rendering when text has different scales in the X/Y axes.  This regressed after librsvg 2.52.5, when Pango had to revert its fix for the same bug.  Now librsvg renders all text as paths, and does the scaling itself.  Please file a bug if you have evidence that this presents a performance problem for you.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
