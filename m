From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: 2.03.21 -> 2.03.22
Date: Wed, 09 Aug 2023 02:39:38 +0000
Message-ID: <246959.r1568616105@nixpkgs.nixlore.dev>
In-Reply-To: <246959@nixpkgs.nixlore.dev>
References: <246959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246959#pullrequestreview-1568616105
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM; lvm2 works fine on x86_64-linux but the aarch64 build seems to have some issues which don't seem like they are comming from a timeout. Can you do a rebase so we can see if it was just something broken in staging?
