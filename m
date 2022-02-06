From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flax: 0.3.6 -> 0.4.0
Date: Sun, 06 Feb 2022 21:08:20 +0000
Message-ID: <158287.c1030914666@nixpkgs.nixlore.dev>
In-Reply-To: <158287@nixpkgs.nixlore.dev>
References: <158287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158287#issuecomment-1030914666
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have access to other platforms to check ATM and the logs for the failing builds in `Checks` tab that I see are not very informative, but IIUC `flax` itself shouldn't be platform-dependent? Some of its dependencies are platform-dependent indeed (e.g. `jaxlib` that's used in some of the dependent packages as `buildInputs` or `checkInputs`), so the right thing would be to mark `jaxlib` as platform-dependent and not `flax` itself? We can do it next time when updating `jaxlib`, for instance?
