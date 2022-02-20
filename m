From: "ELD" <ELD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Sun, 20 Feb 2022 21:16:59 +0000
Message-ID: <160876.c1046322666@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1046322666
X-GitHub-Login: ELD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdahm that's what I ended up doing, too. I tried hacking on `nixpkgs` to fix the issues, but I'm still too fuzzy on Nix, in general, to know how to solve the issue. Especially as it relates to including macOS libraries as build inputs. I'm perplexed why the `x86_64-darwin` fix was insufficient for `aarch64-darwin`.
