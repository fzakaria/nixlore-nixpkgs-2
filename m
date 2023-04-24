From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm service module: make /run/gdm/.config/monitors.xml configurable
Date: Mon, 24 Apr 2023 17:20:21 +0000
Message-ID: <227963.r1398488089@nixpkgs.nixlore.dev>
In-Reply-To: <227963@nixpkgs.nixlore.dev>
References: <227963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227963#pullrequestreview-1398488089
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously proposed in https://github.com/NixOS/nixpkgs/pull/107850. Sorry, I still do not see a benefit over just using `systemd.tmpfiles.rules` directly.
