From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: 1.26.3 -> 1.26.4, python2Packages.urllib3: add patch for CVE-2021-28363
Date: Mon, 29 Mar 2021 03:07:31 +0000
Message-ID: <117891.c809033637@nixpkgs.nixlore.dev>
In-Reply-To: <117891@nixpkgs.nixlore.dev>
References: <117891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117891#issuecomment-809033637
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117891` at e7d4edfe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  133 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aqemu
- awsebcli
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- couchdb
- hadoop
- hadoop_2_7
- ...

  9478 packages skipped due to time constraints:

- EBTKS
- R
- abcl
- acd-cli
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agda (agdaPackages.agda)
- agda-pkg
- ...

  8 packages built successfully:

- python38Packages.betamax
- python38Packages.flask
- python38Packages.pytest-localserver
- python38Packages.requests
- python38Packages.responses
- python38Packages.sphinx
- python38Packages.urllib3
- python38Packages.werkzeug

  2 suggestions:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/urllib3/default.nix:15:3:
```
   |
15 | , pythonOlder
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/urllib3/default.nix:15:3:
```
   |
15 | , pythonOlder
   |   ^
```
