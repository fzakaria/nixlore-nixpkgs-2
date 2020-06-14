From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: itch.io app
Date: Sun, 14 Jun 2020 14:18:29 +0000
Message-ID: <90233.c643772800@nixpkgs.nixlore.dev>
In-Reply-To: <90233@nixpkgs.nixlore.dev>
References: <90233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90233#issuecomment-643772800
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru I think that one just downloads a precompiled release from itch.io

My first attempt of packaging this was by following https://nixos.org/nixpkgs/manual/#node.js and just add `itch` to `pkgs/development/node-packages/node-packages.json`. That did not work however because the app does not exist on npmjs as far as I can see.

According to https://itch.io/docs/itch/developing/getting-started.html it should just be installed by a `git clone` and `npm install`. But I cannot find any documentation about what the nixpkgs approach would be for this.
