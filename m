From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc: don't produce non-free binaries by default
Date: Wed, 10 Nov 2021 02:03:46 +0000
Message-ID: <145072.c964713056@nixpkgs.nixlore.dev>
In-Reply-To: <145072@nixpkgs.nixlore.dev>
References: <145072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145072#issuecomment-964713056
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually only using `openconnect` ([nix expr](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/openconnect/default.nix)), which relies on a script called `vpnc-script` ([nix expr](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/vpnc-scripts/default.nix)).  But that script does not come from the `vpnc` package, it appears to be a fork (see [this openconnect documentation page](https://www.infradead.org/openconnect/vpnc-script.html) and [this commit](https://gitlab.com/openconnect/vpnc-scripts/-/commit/02b674554db6cf662283ed74941564ccb9c5a8a4)).  I'm unable to test `vpnc` itself.  :-(
