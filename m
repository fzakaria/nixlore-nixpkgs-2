From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: add python3.pkgs.matplotlib
Date: Tue, 27 Jun 2023 13:53:25 +0000
Message-ID: <233451.r1500943253@nixpkgs.nixlore.dev>
In-Reply-To: <233451@nixpkgs.nixlore.dev>
References: <233451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233451#pullrequestreview-1500943253
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me now and I successfully built `nixosTests.home-assistant` (which transitively depends on `python311Packages.matplotlib`) on both x86_64-linux and aarch64-linux after adding `environment.noXlibs = true`

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
