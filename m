From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pantheon.wingpannel-applications-menu: applications not reloaded when installed
Date: Sat, 24 Oct 2020 04:04:50 +0000
Message-ID: <101527.c715669593@nixpkgs.nixlore.dev>
In-Reply-To: <101527@nixpkgs.nixlore.dev>
References: <101527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101527#issuecomment-715669593
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Correction: and not only monitor each directory, but also resolve all symlinks and monitor each symlink individually. E.g. in this specific case the directory in question is `$HOME/.nix-profile/share/applications`, however to catch the change one needs to realise that `$HOME/.nixp-profile` is a symlink, which points to another symlink(2), which points to something useful; and the event we are interested in is the change of symlink(2).)
