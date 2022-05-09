From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFirefox: handle binary wrappers
Date: Mon, 09 May 2022 05:16:23 +0000
Message-ID: <171985.c1120651976@nixpkgs.nixlore.dev>
In-Reply-To: <171985@nixpkgs.nixlore.dev>
References: <171985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171985#issuecomment-1120651976
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this could be avoided by wrapping `/lib/$libName/firefox` instead of `/bin/firefox`, and I'd like to look into that in the future, but for now I'm just fixing the immediate problem.

Beware that `wrapFirefox` is also used by packages that don't have much to do with Firefox, e.g. `midori` (webkit-based).
