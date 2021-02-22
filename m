From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Feb 2021 18:53:26 +0000
Message-ID: <113716.c783594680@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-783594680
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to declare declarative networks in extraConf and set configFile.path to include temporary networks?

AFAIU no. This path will be passed to `wpa_supplicant` with `-I` and then we have the exact same issue as described above.
