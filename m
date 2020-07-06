From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: 0.20 -> 0.21
Date: Mon, 06 Jul 2020 04:47:39 +0000
Message-ID: <92047.c654012223@nixpkgs.nixlore.dev>
In-Reply-To: <92047@nixpkgs.nixlore.dev>
References: <92047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92047#issuecomment-654012223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there was a [code change](https://github.com/analogdevicesinc/libiio/commit/8a824178ab9f0ebae30c1a966771b216512dd70c) our substitution silently fail. I discovered it during clean-ups so I converted the replacement to a patch.

I also noticed that pkg-config file contains incorrect values so I opened a PR upstream fixing that: https://github.com/analogdevicesinc/libiio/pull/563
