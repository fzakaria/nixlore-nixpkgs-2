From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin bootstrap tools compilation issue with custom prefix
Date: Sat, 30 Apr 2022 12:23:46 +0000
Message-ID: <131254.c1113980095@nixpkgs.nixlore.dev>
In-Reply-To: <131254@nixpkgs.nixlore.dev>
References: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254#issuecomment-1113980095
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, that's gonna be somewhat painful. The bootstrap itself isn't terrible to build but you need to rebuild stdenv for every new bootstrap tarball. Hit me up when you're ready to dive into this if you can't figure out how to pass a new bootstrap tarball in, I have some patches to allow me to do that.
