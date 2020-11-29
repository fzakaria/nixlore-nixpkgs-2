From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 29 Nov 2020 20:31:59 +0000
Message-ID: <103121.c735449671@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-735449671
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-tmfiles` only runs at NixOS activation and on bootup, and the folders it created might be shadowed by mounts happening later.

Also see https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733963047 for a slighly more verbose rant ;-)
