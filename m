From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Mon, 23 Aug 2021 18:04:55 +0000
Message-ID: <110873.rc694194808@nixpkgs.nixlore.dev>
In-Reply-To: <110873.rc693462189@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.rc693462189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r694194808
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs-tests.nix b/nixos/tests/zfs-tests.nix
> @@ -0,0 +1,221 @@
> [...]
> +          "zfs",
> +          # 00:04
> +          "zfs_sysfs",
> +          # 04:54
> +          # "zpool_add",
> +          # 03:06
> +          # "zpool_reopen",
> +      ]

Looks good, but I am concerned that some of the shorter tests will cause ~20s startup time and then 2 seconds test time. Not sure how bad that is though.
