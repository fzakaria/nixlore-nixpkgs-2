From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amaranth{,-soc,-boards}: update and rename from nmigen, glasgow: unstable-2021-03-02 -> unstable-2021-12-12
Date: Tue, 11 Jan 2022 09:12:20 +0000
Message-ID: <153163.r848876127@nixpkgs.nixlore.dev>
In-Reply-To: <153163@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163#pullrequestreview-848876127
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSOC will likely continue to use M-Labs's nmigen, as it contains changes not in amaranth AFAIK. It would be nice for me if you instead of removing nmigen, leave it as-is (with me as maintainer possibly, maintainers.l-as). I don't feel strongly against using amaranth as a dependency for glasgow etc.
