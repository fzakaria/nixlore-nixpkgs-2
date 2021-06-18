From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Fri, 18 Jun 2021 04:28:10 +0000
Message-ID: <118340.c863746465@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-863746465
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@legendofmiracles @dotlambda  it seems the QMK [`shell.nix`](https://github.com/qmk/qmk_firmware/blob/master/shell.nix) needs an update as well, as it has a local copy ([`bin/qmk`](https://github.com/qmk/qmk_firmware/blob/master/bin/qmk)) that runs that is trying to import all these extra dependencies.
