From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: init demos output
Date: Mon, 05 Oct 2020 01:48:32 +0000
Message-ID: <99594.c703355498@nixpkgs.nixlore.dev>
In-Reply-To: <99594@nixpkgs.nixlore.dev>
References: <99594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99594#issuecomment-703355498
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As shown by the second diffoscope output, this adds a dependency on libX11 for the "dev" package, which I would like to avoid but I'm not sure how to go about that. Any ideas?

I believe the only option is to not add `x11` to the propagated build inputs. So you have to have the demos in their own package and not as an extra output.
