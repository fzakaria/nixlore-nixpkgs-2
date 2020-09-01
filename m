From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Discord doesn't use xdg-open correctly when using sway
Date: Tue, 01 Sep 2020 21:00:43 +0000
Message-ID: <96897.c685129788@nixpkgs.nixlore.dev>
In-Reply-To: <96897@nixpkgs.nixlore.dev>
References: <96897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96897#issuecomment-685129788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently rebuilding Chromium with `nix-env -f . -iA chromium`, how do I avoid the full rebuild?

you can only avoid it if hydra populated the binary cache for you. You most likely CANT avoid it in this situation.
