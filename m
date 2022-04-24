From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rapidfuzz: 2.0.8 -> 2.0.11
Date: Sun, 24 Apr 2022 15:34:29 +0000
Message-ID: <170017.c1107864692@nixpkgs.nixlore.dev>
In-Reply-To: <170017@nixpkgs.nixlore.dev>
References: <170017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170017#issuecomment-1107864692
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  postPatch = ''
    sed -i '/^#if __has_include (<immintrin\.h>)/,/^#endif/d' taskflow/utility/os.hpp
  '';
```
Achieves this successfully for me
