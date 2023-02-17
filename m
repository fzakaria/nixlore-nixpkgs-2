From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.25.1 -> 3.25.2
Date: Fri, 17 Feb 2023 19:40:05 +0000
Message-ID: <215366.c1435146956@nixpkgs.nixlore.dev>
In-Reply-To: <215366@nixpkgs.nixlore.dev>
References: <215366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215366#issuecomment-1435146956
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General question: How do you generate a hash in this form we see in the previous version?

```
sha256-tTqhD6gr/4TM21kGWSe3LTvuSfTYYmEkn8CYSzs2cpE=
```

When I do `nix-prefetch-url --unpack https://cmake.org/files/v3.25/cmake-3.25.2.tar.gz`, I get it like this:

```
0f10k506gdwygixsv7mcd6b3wjw6k8mgfpl4m78kagbm2gvh6g23
```

Which seems to work but I would keep it in the current format if possible for my next PR
