From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation support for systemd broken
Date: Mon, 01 Mar 2021 22:40:57 +0000
Message-ID: <114687.c788358306@nixpkgs.nixlore.dev>
In-Reply-To: <114687@nixpkgs.nixlore.dev>
References: <114687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114687#issuecomment-788358306
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, I just saw something like this. The wrapped python isn't get spliced for some reason. I guess we can use `buildPackages.python.pkgs.wrapPython` until we figure it out?
