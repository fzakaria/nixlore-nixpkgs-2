From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 1.6.5 -> 1.6.6
Date: Wed, 10 Jun 2020 23:35:18 +0000
Message-ID: <89987.r428497663@nixpkgs.nixlore.dev>
In-Reply-To: <89987@nixpkgs.nixlore.dev>
References: <89987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89987#pullrequestreview-428497663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

doesn't seem to build for me:
```
builder for '/nix/store/jg7z2a57g2wc720knji70abl3hyyd3cn-icewm-1.6.6.drv' failed with exit code 1; last 10 log lines:
     or else 'yximage' must be enabled by -DCONFIG_LIBPNG=on.
     The latter requires -DCONFIG_XPM=on, while -DCONFIG_LIBJPEG=on is recommended.
     The first provides optional support for SVG with -DCONFIG_LIBRSVG=on.
      Cursor support requires either -DCONFIG_XPM=on or -DCONFIG_IMLIB=on.



  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
cannot build derivation '/nix/store/s97hbd4i7zn1hndca9ah6vlb470njwnq-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 11 copied (7.6 MiB), 1.3 MiB DL]
error: build of '/nix/store/s97hbd4i7zn1hndca9ah6vlb470njwnq-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/89987
1 package failed to build:
icewm
```
