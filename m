From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hunspell dictionaries require per-user installation.
Date: Mon, 17 Aug 2020 22:46:54 +0000
Message-ID: <95455.c675152169@nixpkgs.nixlore.dev>
In-Reply-To: <95455@nixpkgs.nixlore.dev>
References: <95455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95455#issuecomment-675152169
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I have a workaround for 20.03 which is also more nix-y I guess. Use in `systemPackages`:

``` nix
hunspellWithDicts [ hunspellDicts.en-us hunspellDicts.en-us-large ]
```

Instead of installing the dictionaries globally.
