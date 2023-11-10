From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-tmff2: init at v0.81
Date: Fri, 10 Nov 2023 09:50:01 +0000
Message-ID: <257386.rc1389174636@nixpkgs.nixlore.dev>
In-Reply-To: <257386.patch.546fc20314e7@nixpkgs.nixlore.dev>
References: <257386@nixpkgs.nixlore.dev> <257386.patch.546fc20314e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257386#discussion_r1389174636
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "hid-tmff2";
> +  version = "v0.81";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kimplul";
> +    repo = "hid-tmff2";
> +    rev = "ca168637fbfb085ebc9ade0c47fa0653dac5d25b";
> +    hash = "sha256-7AlBxFUqw0nFl9f03WWDhUQsd1RCdtvcUeVWfcO9J8Q=";

```
error: hash mismatch in fixed-output derivation '/nix/store/l58rmv4nv7wd27fx1hnqaq42zkl3km6l-source.drv':
         specified: sha256-7AlBxFUqw0nFl9f03WWDhUQsd1RCdtvcUeVWfcO9J8Q=
            got:    sha256-Nm5m5xjwJGy+ia4nTkvPZynIxUj6MVGGbSNmIcIpziM=
```
