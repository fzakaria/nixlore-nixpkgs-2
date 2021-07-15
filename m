From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Thu, 15 Jul 2021 18:20:28 +0000
Message-ID: <130248.r707687453@nixpkgs.nixlore.dev>
In-Reply-To: <130248@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#pullrequestreview-707687453
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! The package was in need of a cleanup like this.
I built `mkvtoolnix` and `mkvtoolnix-cli` and tested all tools and the GUI: looks all right.

The only issue I noticed is the closure size of `mkvtoolnix-cli` went from 81M to 463M, but I'm not sure if this is due to the version change. Maybe Qt being included in the cli?
