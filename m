From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Tue, 12 Jan 2021 20:10:27 +0000
Message-ID: <107933.c758909224@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-758909224
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, there's the `rubyPackages` section in `all-packages.nix` that looks like it should have the line:
```
rubyPackages_3_0 = recurseIntoAttrs ruby_3_0.gems;
```
