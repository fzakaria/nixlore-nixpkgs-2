From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beam modules throw `bus error` in aarch64-darwin on macOS 14 Sonoma
Date: Mon, 02 Oct 2023 21:27:07 +0000
Message-ID: <258100.c1743791949@nixpkgs.nixlore.dev>
In-Reply-To: <258100@nixpkgs.nixlore.dev>
References: <258100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258100#issuecomment-1743791949
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Beam packages built with `erlangR26` works fine, however some packages doesn’t support it yet like `elixir-ls`. workaround for now is disabling jit on the erlang building!
