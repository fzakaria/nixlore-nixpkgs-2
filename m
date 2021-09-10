From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Fri, 10 Sep 2021 02:56:50 +0000
Message-ID: <137186.c916591567@nixpkgs.nixlore.dev>
In-Reply-To: <137186@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#issuecomment-916591567
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried that and get this error:
```
> cannot read '/nix/store/f5dq93qr8883v0yxwb5yw48dq52pyq4s-package.json/package.json', since path '/nix/store/x3zh737jwdk0gf6hb2909jah7wvw70ag-package.json.drv' is not valid, at /nix/store/mj6h8yr62kfprs6h4k7k3s98ysyd96bd-source/lib/trivial.nix:282:24
```

So I think `patchedPackageJSON` is fine the way it is, but `$out` isn't where we think it is? I'm not entirely sure
