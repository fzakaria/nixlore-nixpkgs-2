From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Sat, 20 Nov 2021 02:52:12 +0000
Message-ID: <138180.c974581303@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974581303
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While related, that PR is not a dependency to this one, they're fairly orthogonal changes. It's more just the case that NVidia users really need both for sway to work out-of-box. This PR is still beneficial to non-nvidia users, doesn't rely on mesa's gbm loading, etc.
