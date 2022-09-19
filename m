From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disable builds globally for manually downloaded packages
Date: Mon, 19 Sep 2022 23:58:46 +0000
Message-ID: <191983.c1251689557@nixpkgs.nixlore.dev>
In-Reply-To: <191983@nixpkgs.nixlore.dev>
References: <191983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191983#issuecomment-1251689557
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra already will not build unfree software.

Skipping `unfree` is not the same intended behavior.
Is common to nixpkgs-review to build unfree packages, like drivers.
Only a subset of unfree should have builds skipped.
