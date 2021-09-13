From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Mon, 13 Sep 2021 03:23:25 +0000
Message-ID: <126080.c917806597@nixpkgs.nixlore.dev>
In-Reply-To: <126080@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#issuecomment-917806597
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tomfitzhenry 0.4.0 is released! And here is my package:
https://github.com/VergeDX/config-nixpkgs/blob/master/packages/gui/clapper.nix

Great! 0.4.0 fixes the issues this PR had re the binary using argv[0] to build a resource path (which broke when wrapGapps changed argv[0]).
