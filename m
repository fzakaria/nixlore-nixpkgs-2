From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.inotify: disable on darwin
Date: Fri, 07 Jul 2023 07:51:49 +0000
Message-ID: <242015.r1518211923@nixpkgs.nixlore.dev>
In-Reply-To: <242015@nixpkgs.nixlore.dev>
References: <242015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242015#pullrequestreview-1518211923
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wait... inotify is built as a pecl and it's located in `pkgs/development/php-packages/inotify/default.nix`

We should mark it there instead.

And it's already marked as broken on darwin.
