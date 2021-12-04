From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Sat, 04 Dec 2021 13:16:33 +0000
Message-ID: <147011.c986025907@nixpkgs.nixlore.dev>
In-Reply-To: <147011@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#issuecomment-986025907
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated this PR to strip debug symbols for `supercolliderPlugins.sc3-plugins` in the `share` directory in addition to `lib`, which reduces the closure size significantly by removing references to `stdenv.cc.cc`

I also rebased on latest `master` and re-ran tests and nixpkgs-review
