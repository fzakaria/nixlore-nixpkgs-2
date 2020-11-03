From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.17.0
Date: Tue, 03 Nov 2020 07:17:47 +0000
Message-ID: <102455.c720947712@nixpkgs.nixlore.dev>
In-Reply-To: <102455@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455#issuecomment-720947712
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 it looks like the problem comes from `psutil`, drawn in by the dask/distributed tests, so I'm disabling those tests on darwin.
