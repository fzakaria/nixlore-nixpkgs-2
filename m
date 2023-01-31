From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 12:24:14 +0000
Message-ID: <213256.r1276892031@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#pullrequestreview-1276892031
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this! I think using mdoc is the best solution for man pages by far. Convenience improvements like splitting out common sections can still be achieved using a very simple build system.

Adding a README for documentation writers would be nice which tells them about [mdoc(7)](https://man.openbsd.org/mdoc) and when to use e.g. `Va`, `Pa`, `Ql`, … so that stuff is consistent.

The man pages could obviously still be improved a lot, but that is besides the point since this PR is just for conversion. Feel free to ignore any suggestions that are besides the point of this PR that slipped in…

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
