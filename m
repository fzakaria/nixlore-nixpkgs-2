From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-tmff2: init at v0.81
Date: Tue, 17 Oct 2023 22:45:06 +0000
Message-ID: <257386.rc1362895204@nixpkgs.nixlore.dev>
In-Reply-To: <257386.patch.546fc20314e7@nixpkgs.nixlore.dev>
References: <257386@nixpkgs.nixlore.dev> <257386.patch.546fc20314e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257386#discussion_r1362895204
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "unstable-2023-09-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kimplul";
> +    repo = "hid-tmff2";
> +    rev = "b2872a893afd0f9cd0bfd4644348f3b8645edbed";
> +    hash = "sha256-7AlBxFUqw0nFl9f03WWDhUQsd1RCdtvcUeVWfcO9J8Q=";
> +    fetchSubmodules = true;

```suggestion
    # for hid-tminit
    fetchSubmodules = true;
```
