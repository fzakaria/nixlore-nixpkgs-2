From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 22 Jul 2022 14:51:18 +0000
Message-ID: <180732.c1192654014@nixpkgs.nixlore.dev>
In-Reply-To: <180732@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#issuecomment-1192654014
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and added `strictDeps = true` to make sure `buildInputs` and `nativeBuildInputs` don't get mixed up, even though cross-compilation for Sonic Pi won't work until cross-compilation for Erlang/Elixir is fixed in nixpkgs (but theoretically it should work once that is fixed)
