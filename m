From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 15:28:05 +0000
Message-ID: <107768.c751750810@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751750810
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried checking it out via git instead of having an inbetween file format:

```
  src = fetchgit {
    url    = "https://github.com/scop/bash-completion.git";
    rev    = "refs/tags/" + version;
    sha256 = "1kyj62wp4sd8629r1gx5ggnkkjfkwvggj98d6cwlx14y3iri0l87";
  };
```

Hilariously, I ended up with 1kyj62wp4sd8629r1gx5ggnkkjfkwvggj98d6cwlx14y3iri0l87 as a hash, just as seen in https://github.com/NixOS/nixpkgs/pull/107736 and https://github.com/NixOS/nixpkgs/pull/107511


I also tried checking it out on HFS+, same issue.
