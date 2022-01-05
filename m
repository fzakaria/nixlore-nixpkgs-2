From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit-learn doesn't build on 21.11
Date: Wed, 05 Jan 2022 00:55:20 +0000
Message-ID: <153202.c1005290664@nixpkgs.nixlore.dev>
In-Reply-To: <153202@nixpkgs.nixlore.dev>
References: <153202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153202#issuecomment-1005290664
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to https://github.com/NixOS/nixpkgs/commit/065d1fad7a538e178260137b2c042d3348821798 (openblas 0.3.17 -> 0.3.18)
