From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Mon, 01 Aug 2022 16:55:12 +0000
Message-ID: <182577.c1201464130@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#issuecomment-1201464130
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can merge it like this until we figure out how to get the specialisation stuff to work?

Sounds good. I updated the PR with your suggestion, slightly modified to get the attrSets combined as expected. (Needed to use recursiveUpdate instead of `//`)
