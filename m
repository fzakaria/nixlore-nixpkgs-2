From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross bootstrap tools have broken stackprotector support
Date: Wed, 13 Oct 2021 23:17:01 +0000
Message-ID: <113977.c942789867@nixpkgs.nixlore.dev>
In-Reply-To: <113977@nixpkgs.nixlore.dev>
References: <113977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113977#issuecomment-942789867
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This compiler /is/ stage4, and is exposed as stdenv.cc.

Oh, it might be worth it to rebuild the compiler in stage4 then.
