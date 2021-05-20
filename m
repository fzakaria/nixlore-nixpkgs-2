From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: ensure temporary directories are cleaned up
Date: Thu, 20 May 2021 20:33:19 +0000
Message-ID: <123748.c845457655@nixpkgs.nixlore.dev>
In-Reply-To: <123748@nixpkgs.nixlore.dev>
References: <123748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123748#issuecomment-845457655
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash of patch seems to mismatch for me, maybe forgot to update it after changing the commit?

```
error: hash mismatch in fixed-output derivation '/nix/store/d8finzvlqryyklcf88sj5jpa5bj4h2wi-71057bb881f00cec983d3a42b07655834301f73e.patch.drv':
         specified: sha256-tT7UquL8iXEe0JvHuQeJ4QXQ4iboI1b3gcVL3wApP4c=
            got:    sha256-uQpW9wmVINWmPQOSNJhhN4iCYDo7NCIaygGakqJcn9I=
```

Rebuilding rubyPackages.racc with this change results in no unreproducibility for me, so this LGTM. Same for rubyPackages.nokogiri.
