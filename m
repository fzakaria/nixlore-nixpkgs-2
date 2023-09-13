From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Wed, 13 Sep 2023 19:49:43 +0000
Message-ID: <254772.c1718225511@nixpkgs.nixlore.dev>
In-Reply-To: <254772@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#issuecomment-1718225511
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully final update: in the end I'd rather not package plugins with missing dependencies at all. The plugins in question are not all relevant for NixOS in any case (e.g. the ones that check the status of some other Linux package manager), but hopefully the remaining ones can be packaged at some point.
