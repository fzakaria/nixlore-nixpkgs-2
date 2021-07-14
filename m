From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orocos-kdl: 1.5.0 propagation fix
Date: Wed, 14 Jul 2021 01:29:27 +0000
Message-ID: <130147.c879511828@nixpkgs.nixlore.dev>
In-Reply-To: <130147@nixpkgs.nixlore.dev>
References: <130147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130147#issuecomment-879511828
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this doesn't increase the closure size, since Eigen is already referenced in the pkgconfig file.
