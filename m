From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.probe-rs.probe-rs-debugger
Date: Mon, 28 Nov 2022 21:32:45 +0000
Message-ID: <202283.c1329787454@nixpkgs.nixlore.dev>
In-Reply-To: <202283@nixpkgs.nixlore.dev>
References: <202283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202283#issuecomment-1329787454
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a branch but I've been working out of a flake [here](https://github.com/mayl/probe-rs-debugger-flake).  I got it working by downloading a pre-built extension, but I'd like to get it building from source.

You can toggle between fetching a pre-built extension and trying to build one with the `buildFromSource` attribute in my flake [here](https://github.com/mayl/probe-rs-debugger-flake/blob/08d3ea1fb6248725d748e872272b797b76b50a99/flake.nix#L12).
