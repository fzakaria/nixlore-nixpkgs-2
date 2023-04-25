From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Tue, 25 Apr 2023 00:33:22 +0000
Message-ID: <227125.c1520995127@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1520995127
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits squashed.

I also re-run `nix-build lib/tests/maintainers.nix` and `nix-build -A fishPlugins.sdkman-for-fish`, just in case.

The resulting files seem fine:
````
> tree /nix/store/w7mxx3rw2wc9qzwlpphla7sxgf769z0a-fishplugin-sdkman-for-fish-1.4.0
/nix/store/w7mxx3rw2wc9qzwlpphla7sxgf769z0a-fishplugin-sdkman-for-fish-1.4.0
└── share
    └── fish
        ├── vendor_completions.d
        │   └── sdk.fish
        ├── vendor_conf.d
        │   └── sdk.fish
        └── vendor_functions.d
            └── sdk.fish
````

I don't think it's strictly needed given installing this is just a matter of copying files to the right place, but... do you happen to know if I can somehow reference this PR from my `home.nix` to test it? (sorry to be a newb)
