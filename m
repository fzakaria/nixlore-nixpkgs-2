From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 24 May 2022 17:17:13 +0000
Message-ID: <169296.c1136218324@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1136218324
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: Function called without required argument "epoxy" at /nix/store/bbc994ix1pmxmfa4dinl2s9m91nnalz7-source/pkgs/development/libraries/qt-6/modules/qtbase.nix:40, did you mean "poly" or "reproxy"?
(use '--show-trace' to show detailed location information)

should be libepoxy: `383:  epoxy = libepoxy; # Added 2021-11-11`
