From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: update
Date: Sun, 09 Jul 2023 21:34:45 +0000
Message-ID: <242493.c1627831418@nixpkgs.nixlore.dev>
In-Reply-To: <242493@nixpkgs.nixlore.dev>
References: <242493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242493#issuecomment-1627831418
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we should make the jetbrains update script call the plugin update script. @GenericNerdyUsername what do you think?

Might have to be careful about the plugin updater script using a module that the ide updater doesnt (so you got a `ModuleNotFoundError` bc it isnt in the nix-shell shebang), but other than that, seems like a perfectly good solution
