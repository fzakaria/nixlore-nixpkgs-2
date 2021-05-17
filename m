From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Mon, 17 May 2021 04:38:46 +0000
Message-ID: <123318.c841978314@nixpkgs.nixlore.dev>
In-Reply-To: <123318@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#issuecomment-841978314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123318` at fe155726 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  206 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aqemu
- awsebcli
- bareos
- belle-sip
- bonfire
- cassandra_2_1
- cassandra_2_2
- cvc4
- deeptools
- ...

  9548 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- acd-cli
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agda-pkg
- ...

  14 packages built successfully:

- python38Packages.betamax
- python38Packages.flask
- python38Packages.pytest-localserver
- python38Packages.requests
- python38Packages.requests-mock
- python38Packages.requests_download
- python38Packages.responses
- python38Packages.werkzeug
- python39Packages.betamax
- python39Packages.flask
- python39Packages.pytest-localserver
- python39Packages.requests
- python39Packages.responses
- python39Packages.werkzeug

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/requests/default.nix:23:15:
```
   |
23 |   patches = [ ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 123318` at fe155726 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  144 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aqemu
- awsebcli
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- ...

  9781 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- acd-cli
- acousticbrainz-client
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- ...

  16 packages built successfully:

- knockpy
- python38Packages.betamax
- python38Packages.flask
- python38Packages.pytest-localserver
- python38Packages.requests
- python38Packages.requests-mock
- python38Packages.requests_download
- python38Packages.responses
- python38Packages.werkzeug
- python39Packages.betamax
- python39Packages.flask
- python39Packages.pytest-localserver
- python39Packages.requests
- python39Packages.requests_download
- python39Packages.responses
- python39Packages.werkzeug

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/requests/default.nix:23:15:
```
   |
23 |   patches = [ ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch ];
   |               ^
```
