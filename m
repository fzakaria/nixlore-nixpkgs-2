From: "JuJulius-Pepperwood" <JuJulius-Pepperwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: Revert add an option to let user use offensive
Date: Wed, 16 Nov 2022 18:08:05 +0000
Message-ID: <201391.c1317441647@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1317441647
X-GitHub-Login: JuJulius-Pepperwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a dimension on what upstream means here, which I did not touch. The upstream nixpkgs uses is not the original source of fortune. The maintainer of it imported the original fortune program and the assets. It is closer to a fork, not the authoritative source of fortune. I believe there is some leeway in using a different upstream, which will have the same core fortune source code and non offensive jokes. It would not be a fork, but the exact same core, different assets, if this makes sense.
