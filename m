From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frozen-bubble
Date: Fri, 15 Sep 2023 23:20:25 +0000
Message-ID: <255381.c1722000973@nixpkgs.nixlore.dev>
In-Reply-To: <255381@nixpkgs.nixlore.dev>
References: <255381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255381#issuecomment-1722000973
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like caused by Perl removing a deprecated function; probably requires a cherrypick of https://github.com/PerlGameDev/SDL/pull/304
