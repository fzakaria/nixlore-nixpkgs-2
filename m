From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer: enable sshd by default
Date: Sun, 06 Sep 2020 18:15:57 +0000
Message-ID: <96991.c687860349@nixpkgs.nixlore.dev>
In-Reply-To: <96991@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991#issuecomment-687860349
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fine with having it on by default, but I would like to make sure that the default configuration.nix reflects it, so that people who don't want it on by default aren't surprised

@jonringer, just checking, but this only affects the *installation-device* profile. This means that there is no functional change in defaults elsewhere than on installer isos and installer SD images.
