From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.itinerary
Date: Sat, 12 Dec 2026 20:05:07 +0000
Message-ID: <590210.c7658911652@nixpkgs.nixlore.dev>
In-Reply-To: <590210@nixpkgs.nixlore.dev>
References: <590210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590210#issuecomment-7658911652
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I got a build failure today because `/nix/store/w09ai6ixmvi34wfd9rjy01xal2qdxnh9-itinerary-26.08.3` depends on `/nix/store/8j6w9d13yk1bg2hc3wblhl3wc81r52x1-olm-3.2.16`, which is deprecated AND insecure.
