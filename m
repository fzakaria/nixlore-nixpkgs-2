From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fishnet
Date: Sat, 30 Jan 2021 20:12:47 +0000
Message-ID: <110678.c770274117@nixpkgs.nixlore.dev>
In-Reply-To: <110678@nixpkgs.nixlore.dev>
References: <110678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110678#issuecomment-770274117
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Got myself a lichess key. And got fishnet to work. Though the derivation is rather ugly. The assets have to be modified before fishnet is built as they embed the assets into the rust binary. My plan to improve the derivation is to make a separate derivation for the patched assets which then used as a build time dependency for fishnet. Stay tuned.

Current state: [tu-maurice/nixpkgs@unstable/fishnet-2.2.2](https://github.com/tu-maurice/nixpkgs/tree/unstable/fishnet-2.2.2)
