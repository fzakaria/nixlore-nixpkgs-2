From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpp update broke zeroc-ice compilation
Date: Mon, 28 Sep 2020 16:05:22 +0000
Message-ID: <98581.c700130193@nixpkgs.nixlore.dev>
In-Reply-To: <98581@nixpkgs.nixlore.dev>
References: <98581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98581#issuecomment-700130193
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I see not much of a point on overriding pkgs.mcpp since both derivations share in fact only 1 line (`configureFlags`). I'm going to open a PR which decouples the fork from the original mcpp.
