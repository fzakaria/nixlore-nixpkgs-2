From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 01:09:37 +0000
Message-ID: <108354.rc579899477@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.f30662cec953@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.f30662cec953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r579899477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosmscout/default.nix b/pkgs/development/libraries/libosmscout/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://git.code.sf.net/p/libosmscout/code";
> +    rev = "0c0fde4d9803539c99911389bc918377a93f350c";
> +    sha256 = "1pa459h52kw88mvsdvkz83f4p35vvgsfy2qfjwcj61gj4y9d2rq4";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
