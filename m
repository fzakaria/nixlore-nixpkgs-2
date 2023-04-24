From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 15:26:07 +0000
Message-ID: <227753.c1520388838@nixpkgs.nixlore.dev>
In-Reply-To: <227753@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#issuecomment-1520388838
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But which stages of mkExtension would I use? I need custom installPhase and nothing else from mkExtension is needed, so I would have to disable those. Even buildinputs are different. For all its worth I was getting inspiration from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/blackfire/php-probe.nix which is another unfree extension and also is using mkDerivation
