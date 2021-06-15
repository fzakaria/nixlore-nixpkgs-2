From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonttosfnt: 1.2.1 -> 1.2.2
Date: Tue, 15 Jun 2021 03:21:54 +0000
Message-ID: <126906.c861139306@nixpkgs.nixlore.dev>
In-Reply-To: <126906@nixpkgs.nixlore.dev>
References: <126906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126906#issuecomment-861139306
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script generates derivations with `callPackage` on the same line as the arguments list. That commit breaks those lines, probably because of some automatic formatting. It probably went unseen because the diff was huge anyway (the change affected the whole file).
