From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains-rust-rover: init at 232.9921.46(EAP)
Date: Fri, 15 Sep 2023 18:16:09 +0000
Message-ID: <255283.r1629497412@nixpkgs.nixlore.dev>
In-Reply-To: <255283@nixpkgs.nixlore.dev>
References: <255283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255283#pullrequestreview-1629497412
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple of places rust rover needs to be added to:
- `jetbrains/plugins/tests.nix`
- `FRIENDLY_TO_PLUGIN` in `jetbrains/plugins/update_plugins.py` (it maps to `RUST`)
