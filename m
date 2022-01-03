From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: init
Date: Mon, 03 Jan 2022 17:18:06 +0000
Message-ID: <149423.c1004236948@nixpkgs.nixlore.dev>
In-Reply-To: <149423@nixpkgs.nixlore.dev>
References: <149423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149423#issuecomment-1004236948
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having one test for all three shells sounds fine. maybe you can run shells with `-i` to force them into being interactive and run each one through an `expect` script to do the interacting and response checking. seems like the perfect application for that kind of thing :)
