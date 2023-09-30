From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: add withFlakeCompat flag
Date: Sat, 30 Sep 2023 14:54:49 +0000
Message-ID: <258212.c1741783404@nixpkgs.nixlore.dev>
In-Reply-To: <258212@nixpkgs.nixlore.dev>
References: <258212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258212#issuecomment-1741783404
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Different from the approach of https://github.com/NixOS/nixpkgs/pull/143999, this one doesn't introduce a new package and it is backward compatible (by default there is no wrapper, and it only creates a wrapper if the user sets `withFlakeCompat = true`).

CC @roberth since you reviewed the last PR. I think this is an acceptable workaround to be available until a proper solution is in place, but want your opinion here.
