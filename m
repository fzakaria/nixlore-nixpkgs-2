From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openems: init at unstable-2020-02-15
Date: Sun, 27 Sep 2020 18:30:10 +0000
Message-ID: <95196.c699670634@nixpkgs.nixlore.dev>
In-Reply-To: <95196@nixpkgs.nixlore.dev>
References: <95196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95196#issuecomment-699670634
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and indeed the nixpkgs derivation for hdf5 doesn't seem to install any include files.

the source will probably need to be patched so that it cant find it.

Or the include dir could just be symlinked in postInstall
