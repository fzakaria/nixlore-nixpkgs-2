From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.10.8 -> 0.10.9
Date: Sat, 24 Jun 2023 19:39:05 +0000
Message-ID: <239083.c1605702082@nixpkgs.nixlore.dev>
In-Reply-To: <239083@nixpkgs.nixlore.dev>
References: <239083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239083#issuecomment-1605702082
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so that's some ugly sed, but it makes it work with hash stability on all four platform tuples I tried ([aarch64, x86_64] x [darwin, linux])

I guess I should bug gst-plugins-rs upstream sooner rather than later to move off the color-name dependency, since the color-name maintainer never replied to my PR that fixes their problem. That's not something that needs to be blocking this bump though
