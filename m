From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice Version: 7.3.7.2 not building on unstable
Date: Sun, 05 Feb 2023 04:13:19 +0000
Message-ID: <213502.c1416918070@nixpkgs.nixlore.dev>
In-Reply-To: <213502@nixpkgs.nixlore.dev>
References: <213502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213502#issuecomment-1416918070
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Libreoffice  not building on unstable (23/02/05).
...
checking for exit in -lboost_iostreams... yes
checking whether the Boost::Locale library is available... yes
checking for exit in -lboost_locale... yes
checking for boost/shared_ptr.hpp... yes
checking for boost/spirit/include/classic_core.hpp... yes
checking which mdds to use... external
checking for mdds-2.0 >= 2.0.0... no
configure: error: Package requirements (mdds-2.0 >= 2.0.0) were not met:

No package 'mdds-2.0' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables MDDS_CFLAGS
and MDDS_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
error: builder for '/nix/store/gr8vnr6avsfrlhss1an6j5jzwvnx646k-libreoffice-7.4.2.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/h4fmw5n49z1k3vfcz7qd94gaf7q6lpf1-libreoffice-7.4.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v0zb5qwir973za12zlldpvzcsmv7174y-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xx95dcnczf9jg2jd9vp8xyqnf2yxjasz-nixos-system-bx26-23.05pre447289.9b97ad7b433.drv' failed to build
