From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Tue, 01 Aug 2023 04:22:01 +0000
Message-ID: <244647.c1659542695@nixpkgs.nixlore.dev>
In-Reply-To: <244647@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#issuecomment-1659542695
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it doesn't work on non-NixOS systems because of missing 3d acceleration.
This can be fixed using [nixGL](https://github.com/guibou/nixGL)
You can also make your own wrapper https://github.com/guibou/nixGL/issues/44#issuecomment-1361524862
