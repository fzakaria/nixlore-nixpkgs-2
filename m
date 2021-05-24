From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide: Build against amdvlk
Date: Mon, 24 May 2021 15:32:56 +0000
Message-ID: <123262.c847125105@nixpkgs.nixlore.dev>
In-Reply-To: <123262@nixpkgs.nixlore.dev>
References: <123262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123262#issuecomment-847125105
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@enderger For Fedora, you probably need to use nixGL: https://github.com/guibou/nixGL

I get the same error with an RX 480, no matter whether I use amdvlk or radv:
```
Ignored client type property: "methods"
Ignored client type property: "attributes"
thread 'main' panicked at 'Could not create surface', src/renderer/rendered_window.rs:40:6
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
