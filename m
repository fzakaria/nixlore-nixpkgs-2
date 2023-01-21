From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty go vendor hashes
Date: Sat, 21 Jan 2023 23:44:09 +0000
Message-ID: <211962.c1399358359@nixpkgs.nixlore.dev>
In-Reply-To: <211962@nixpkgs.nixlore.dev>
References: <211962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211962#issuecomment-1399358359
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it already has a warning from `go`: `no dependencies to vendor`

Logs barely show up for successful nix builds with the new cli without `-L`, and It's less notable even if logs are being streamed without the color and bold of nix warnings

There was a brief conversation in the original pull request (#126682) and a nixpkgs-hammering lint was suggested (https://github.com/jtojnar/nixpkgs-hammering/issues/116), though it has been a while since then and things could have changed, and the conversation was quite brief

That said, feel free to open a new pr and receive more comments since I doubt many people would see this conversation in a merged pull request. I don't have a strong opinion on this, I just personally prefer to have eval warnings first instead
