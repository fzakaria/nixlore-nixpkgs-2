From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Sun, 11 Oct 2020 04:23:45 +0000
Message-ID: <99572.c706647896@nixpkgs.nixlore.dev>
In-Reply-To: <99572@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#issuecomment-706647896
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran it through `nixpkgs-fmt`, and set `meta.platforms = platforms.linux ++ platforms.darwin;`. I don't think the libraries are used in any other projects ATM, if they were in the future, should I make separate derivations for the libraries?
