From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab-rs: init at 0.5.5
Date: Thu, 07 Jan 2021 00:00:27 +0000
Message-ID: <108622.rc553025455@nixpkgs.nixlore.dev>
In-Reply-To: <108622.patch.4d76eb1621cd@nixpkgs.nixlore.dev>
References: <108622@nixpkgs.nixlore.dev> <108622.patch.4d76eb1621cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108622#discussion_r553025455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tab-rs/default.nix b/pkgs/tools/misc/tab-rs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "06nip7g5y7jslqj8anvn2z7w1c8yr0gl32bpnzv26xschan4gc2h";
> +  };
> +
> +  cargoSha256 = "1clpl9fi07lms0din8f9m4y6br5jg8k5xsklsqmvgdwf83wyn321";
> +
> +  doCheck = false;

```suggestion
  # many tests are failing
  doCheck = false;
```
