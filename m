From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Telescope, a w3m-like gemini client
Date: Mon, 19 Jul 2021 20:10:34 +0000
Message-ID: <130630.c882826921@nixpkgs.nixlore.dev>
In-Reply-To: <130630@nixpkgs.nixlore.dev>
References: <130630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130630#issuecomment-882826921
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no reference to this derivation, so it never gets called.
> Add it to `pkgs/top-level/all-packages`, for example like this:
> `telescope = callPackage ../applications/networking/browsers/telescope { }; `
>
> For new packages, you need to set a maintainer. Add yourself to `maintainers/maintainers-list.nix` in a separate commit, formatted as `maintainers: add <your name>`. Afterwards, you can add the `meta.maintainers` attribute to your derivation. See [yafetch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/yafetch/default.nix#L27) for reference, for example.
>
> nixpkgs also has some fairly strict guidelines regarding commits, you should squash them into 1 formatted as `pkg: init at <version>`. Do note that the maintainer list addition would need a seperate commit as well.
>
> If you have any further questions, feel free to ask heart

That was really helpful. Thanks for the welcome... I'm new to all this ( github etc etc ), so excuse me in advance.
So if i understand correctly, i should rebase and commit with 'pkg: init at <version>' , add my self as maintainer and it should be fine right?
