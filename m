From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rakudo: 2020.11 -> 2020.12
Date: Fri, 19 Feb 2021 17:04:48 +0000
Message-ID: <107243.c782207159@nixpkgs.nixlore.dev>
In-Reply-To: <107243@nixpkgs.nixlore.dev>
References: <107243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107243#issuecomment-782207159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides "nixfy everything" approach, there is a weird issue about https://github.com/ugexe/Perl6-ecosystems repo lags behind `rakudo` progress.
Many libraries are for older `rakudo`.

`rakudo-packages.nix` can make a compatibility matrix of "`rakudo-XXXX.XX` and its packages"
