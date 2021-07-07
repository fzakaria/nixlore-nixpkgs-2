From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discourse: Updates and fixes
Date: Wed, 07 Jul 2021 12:15:43 +0000
Message-ID: <129464.c875553803@nixpkgs.nixlore.dev>
In-Reply-To: <129464@nixpkgs.nixlore.dev>
References: <129464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129464#issuecomment-875553803
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `master` and pushed another update which removes the architecture bound `libv8` `Gemfile.lock` entries, since they caused runtime errors with the latest version of bundler. The update also makes sure these architecture bound entries are always removed from the lock file by removing the platforms in the updater script.
