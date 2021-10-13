From: "hardselius" <hardselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steampipe: init at 0.8.5
Date: Wed, 13 Oct 2021 20:24:23 +0000
Message-ID: <141351.c942692239@nixpkgs.nixlore.dev>
In-Reply-To: <141351@nixpkgs.nixlore.dev>
References: <141351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141351#issuecomment-942692239
X-GitHub-Login: hardselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work but I get the following errors when I build locally

```
$ nix-build -A steampipe ./default.nix

...

installing
/private/tmp/nix-build-steampipe-0.8.5.drv-0/source
Error: could not create installation directory: /var/empty/.steampipe: mkdir /var/empty/.steampipe: operation not permitted
Error: could not create installation directory: /var/empty/.steampipe: mkdir /var/empty/.steampipe: operation not permitted
Error: could not create installation directory: /var/empty/.steampipe: mkdir /var/empty/.steampipe: operation not permitted
post-installation fixup
strip is /nix/store/9k39i5hk0rpm9zly90299nkjgqxhg5z9-Toolchains/XcodeDefault.xctoolchain/bin/strip
stripping (with command strip and flags -S) in /nix/store/5blvsnm4ab7xs3wjfbh9lygdcq978dwm-steampipe-0.8.5/bin 
patching script interpreter paths in /nix/store/5blvsnm4ab7xs3wjfbh9lygdcq978dwm-steampipe-0.8.5
/nix/store/5blvsnm4ab7xs3wjfbh9lygdcq978dwm-steampipe-0.8.5
```

And the comletion scripts added to `result/share/...` are empty.
