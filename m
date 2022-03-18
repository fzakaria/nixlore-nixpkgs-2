From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Fri, 18 Mar 2022 18:11:51 +0000
Message-ID: <162815.c1072667895@nixpkgs.nixlore.dev>
In-Reply-To: <162815@nixpkgs.nixlore.dev>
References: <162815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815#issuecomment-1072667895
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got _something_ working that doesn't rely on hardcoding a list of Rust plugins. I'm guessing there _has_ to be a smarter way to do this, but I couldn't get any Nix-native methods to work.
