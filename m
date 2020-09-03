From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fpc: 3.0.4 -> 3.2.0, add support for aarch64-linux
Date: Thu, 03 Sep 2020 16:44:13 +0000
Message-ID: <97006.c686616836@nixpkgs.nixlore.dev>
In-Reply-To: <97006@nixpkgs.nixlore.dev>
References: <97006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97006#issuecomment-686616836
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin check has been pending for 2.5h now and I think failure probability is very low (since darwin as a platform is not even enabled for fpc). Merging without it as all other checks pass.
