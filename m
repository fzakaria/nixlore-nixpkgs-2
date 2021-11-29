From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains products hang on launch
Date: Mon, 29 Nov 2021 22:02:51 +0000
Message-ID: <147788.c982064132@nixpkgs.nixlore.dev>
In-Reply-To: <147788@nixpkgs.nixlore.dev>
References: <147788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147788#issuecomment-982064132
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe NONREPARENTING only works on tiling window managers.
My guess as to what's happening is that the startup image is empty. I'm not quite sure how that would happen (the startup image should be in the nix store). Have you tried removing your plugin path or your intellij config?
