From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Sun, 27 Mar 2022 19:25:24 +0000
Message-ID: <164664.c1080003186@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080003186
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to work (and I fear your fix won’t help). `git bisect` leads to 7e20e9039e7f2c41d478441d0ef453a34c1ec57a. Ping @ulrikstrid.
