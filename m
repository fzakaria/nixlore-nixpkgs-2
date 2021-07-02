From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.laravel-installer: init at 4.2.7
Date: Fri, 02 Jul 2021 09:19:32 +0000
Message-ID: <128796.c872852494@nixpkgs.nixlore.dev>
In-Reply-To: <128796@nixpkgs.nixlore.dev>
References: <128796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128796#issuecomment-872852494
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! This could probably be useful to our web team as well :) Could we maybe call this package something more distinguishing, like `laravel-installer`, since laravel has so many parts?

For now I'd say doing things like they're done for `bookstack` is good enough, but we should provide infrastructure for `composer2nix` packages in the future to avoid all this duplication. I know both me and @etu have prototype branches for this; maybe we should organize a meeting to plan the future of `composer` packaging for `nixpkgs`?
