From: "ELD" <ELD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Sat, 09 Apr 2022 17:23:16 +0000
Message-ID: <160876.c1094089530@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1094089530
X-GitHub-Login: ELD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada It looks like it used to be a feature that was removed and enabled by default in [this PR](https://github.com/starship/starship/pull/3547). 

From the looks of [this comment](https://github.com/starship/starship/pull/1019#issuecomment-608326063), it seems that it was tested in a non-Nix environment on macOS, hence why the change went through. So this appears to be a uniquely us/Nix problem that we have to sort through to get to work.
