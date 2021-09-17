From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.agda-input: Fix syntax error
Date: Fri, 17 Sep 2021 12:33:27 +0000
Message-ID: <138199.c921761269@nixpkgs.nixlore.dev>
In-Reply-To: <138199@nixpkgs.nixlore.dev>
References: <138199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138199#issuecomment-921761269
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, I should have tested this better, this _still_ breaks the tarball job -.-

Edit: Or rather, agda2-mode does, so _this_ fix was probably alright.
