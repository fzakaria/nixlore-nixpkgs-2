From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 17:50:11 +0000
Message-ID: <178163.c1159523514@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1159523514
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing `nix::eval_cache::AttrCursor` in the backtrace I renamed `~/.cache/nix` to start clean. It didn't help.
