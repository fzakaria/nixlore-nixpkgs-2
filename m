From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackage dask.dataframe cannot be imported in sandboxed tests
Date: Fri, 23 Apr 2021 18:27:45 +0000
Message-ID: <120307.c825841758@nixpkgs.nixlore.dev>
In-Reply-To: <120307@nixpkgs.nixlore.dev>
References: <120307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120307#issuecomment-825841758
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a clear upstream bug; apparently their `cpu_count` value is not given.
