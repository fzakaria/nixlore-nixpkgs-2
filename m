From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: fix cross compilation
Date: Fri, 30 Sep 2022 19:34:05 +0000
Message-ID: <190170.c1263943696@nixpkgs.nixlore.dev>
In-Reply-To: <190170@nixpkgs.nixlore.dev>
References: <190170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190170#issuecomment-1263943696
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By removing `zlib` from `libid3tag`'s `propagatedBuildInputs`, it has broken package `minidlna`.
