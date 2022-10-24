From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Mon, 24 Oct 2022 06:16:36 +0000
Message-ID: <196565.c1288472109@nixpkgs.nixlore.dev>
In-Reply-To: <196565@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#issuecomment-1288472109
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of pushing this forward, let's remove the `libgcc` patch for now. I removed `libgcc` dependency from `graphite2` as it does not appear to be needed (tested on `aarch64-darwin` and `x86_64-darwin`).
