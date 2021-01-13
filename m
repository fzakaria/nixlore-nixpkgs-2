From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.4.88-modules (aarch64) fails, blocking nixos-unstable
Date: Wed, 13 Jan 2021 13:35:51 +0000
Message-ID: <109252.c759452150@nixpkgs.nixlore.dev>
In-Reply-To: <109252@nixpkgs.nixlore.dev>
References: <109252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109252#issuecomment-759452150
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're looking at the `tested` meta-job that combines things from multiple platforms.

Yeah, I didn't know that it combines things from multiple platforms this way (thought there would be two `tested` jobsets) but I guess that makes sense in hindsight. But in any case it would IMO be nice to have dedicated channels for each architecture (cc #83049) but that is another topic (and I didn't really consider the details).

Anyway, thanks for pushing a fix :)
