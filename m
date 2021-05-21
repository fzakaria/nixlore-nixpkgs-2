From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maturin: 0.10.4 -> 0.10.6
Date: Fri, 21 May 2021 06:39:14 +0000
Message-ID: <123867.r665133133@nixpkgs.nixlore.dev>
In-Reply-To: <123867@nixpkgs.nixlore.dev>
References: <123867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123867#pullrequestreview-665133133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you want to fix darwin?

```
ld: library not found for -liconv
```

should just be `pkgs.darwin.libiconv`
