From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Mon, 26 Sep 2022 02:26:34 +0000
Message-ID: <191926.c1257393449@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1257393449
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are passing for me on aarch64:
```
julia> Test Summary: |     Pass  Broken     Total      Time
julia>   Overall     | 40348763  352659  40701422  14m09.2s
julia>     SUCCESS
```
I'm on `c3.large.arm64` from equinix metal if that matters.
