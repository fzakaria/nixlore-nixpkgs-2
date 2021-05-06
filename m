From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Thu, 06 May 2021 07:57:59 +0000
Message-ID: <105233.c833315964@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-833315964
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go for it. `-i` is relatively rare so if you manage to get past the stdenv, a large part of the tree should build just fine.

It might be worth submitting the `-i` removal to the stdenv as the `-i` semantic is weird (see oilshell/oil#864). `declare -i foo=foo` doesn't even throw an error, it just converts the value to zero.
