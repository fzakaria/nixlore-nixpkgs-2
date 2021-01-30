From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Sat, 30 Jan 2021 04:58:31 +0000
Message-ID: <110405.r579729831@nixpkgs.nixlore.dev>
In-Reply-To: <110405@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#pullrequestreview-579729831
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, built qt5.qtmultimedia on x86_64-linux-gnu and elfutils on x86_64-linux-musl. On master, gdb and aws-c-common already fail to build on musl, so it's hard to see the impact of this, but everything I've tested seems fine. Target staging and this is good to go AFAICT.
