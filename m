From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 3.3.5 -> 4.1.0
Date: Fri, 15 Sep 2023 03:39:47 +0000
Message-ID: <243385.c1720438222@nixpkgs.nixlore.dev>
In-Reply-To: <243385@nixpkgs.nixlore.dev>
References: <243385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243385#issuecomment-1720438222
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPU build for R does work so long as the device parameter is set. The swig build is broken in upstream due to: https://github.com/microsoft/LightGBM/issues/6102. The HDFS build is also broken for now due to a missing library, which I believe is due to something in the upstream repo.
