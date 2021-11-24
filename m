From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sushi can't show videos
Date: Wed, 24 Nov 2021 19:34:05 +0000
Message-ID: <89922.c978165489@nixpkgs.nixlore.dev>
In-Reply-To: <89922@nixpkgs.nixlore.dev>
References: <89922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89922#issuecomment-978165489
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of them depend on base so that would be a dependency cycle. Also we would need to move the wrappers into a separate derivation or we would have to rebuild everything.

@jtojnar if sushi is not a dependent of any package then why would we have to rebuild everything? What do you mean by everything? Perhaps until a separate wrapper derivation is composed we can add a configuration option to the `sushi` nixos module that would add these gstreamer `buildInputs` to it if needed.

Also, `sushi` doesn't work at all for me nowadays, I think since Gnome 41.
