From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Mon, 17 Oct 2022 06:11:49 +0000
Message-ID: <195416.r1143515942@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#pullrequestreview-1143515942
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you test it, make sure you don't have an older version of mepo installed in your PATH, else the scripts from the previous version will override those from this package. (That's exactly what I don't like about the approach of including $PATH into the scripts.)

I drop into a nix shell (which automatically prepend `${mepo}/bin` to $PATH` and mepo with dmenu or zenity, with and without geoclue, are working as expected.
