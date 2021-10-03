From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Sun, 03 Oct 2021 15:57:11 +0000
Message-ID: <140179.c932978096@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#issuecomment-932978096
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should packages opt into such hook?

Sandro suggested running along with rest of python hooks. Converted it to a new hook and placed it to `postPhases`. While at it added python2 cleanup as well.
