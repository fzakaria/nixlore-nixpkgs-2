From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring started to fail to launch
Date: Sat, 12 Dec 2020 12:17:23 +0000
Message-ID: <106732.c743747500@nixpkgs.nixlore.dev>
In-Reply-To: <106732@nixpkgs.nixlore.dev>
References: <106732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106732#issuecomment-743747500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it! 48234fdefa3 (https://github.com/NixOS/nixpkgs/pull/101537 ) . Even on current master, if I disable `trackerSupport` for the gtk3 input of mailspring, it works!
