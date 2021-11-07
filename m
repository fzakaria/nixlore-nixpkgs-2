From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] haskellPackages: update stackage and hackage
Date: Sun, 07 Nov 2021 09:39:54 +0000
Message-ID: <144707.c962572016@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707#issuecomment-962572016
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why [hledger](https://github.com/simonmichael/hledger/) 1.23, released in September, is not included:

By default, if a package is in Stackage we use that version. If there is a newer version on Hackage it is also included with a version suffix.

hledger 1.23 can be found under `haskellPackages.hledger_1_23`.
