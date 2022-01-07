From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: explicitly opt-out GPL-licensed libraries/plugins
Date: Fri, 07 Jan 2022 04:07:12 +0000
Message-ID: <153787.c1007124732@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787#issuecomment-1007124732
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if my interpretation is wrong (IANL), disabling FFTW and MathMore by default seems a bit excessive, as those features are relatively useful and popular. One is expected to use `overrideAttrs` to tailor `root` to their specific needs.
