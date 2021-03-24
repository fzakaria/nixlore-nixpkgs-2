From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: use upstream's installer
Date: Wed, 24 Mar 2021 08:00:22 +0000
Message-ID: <117438.c805589391@nixpkgs.nixlore.dev>
In-Reply-To: <117438@nixpkgs.nixlore.dev>
References: <117438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117438#issuecomment-805589391
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   with a force push since eliminating format related merge conflicts is an
>   explicite goal of nixpkgs-fmt.

One of the benefits of using a common formatter is that since everybody's code is formatted the same way, you're getting fewer conflicts. That's correct. However, all the code needs to be formatted by the tool in order for that to apply which it currently isn't.
