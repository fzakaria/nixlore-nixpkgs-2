From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: use the short form argument to base64 for busybox compatibility.
Date: Thu, 13 Jul 2023 15:14:08 +0000
Message-ID: <241949.rc1262711268@nixpkgs.nixlore.dev>
In-Reply-To: <241949.patch.9d70dfd612b8@nixpkgs.nixlore.dev>
References: <241949@nixpkgs.nixlore.dev> <241949.patch.9d70dfd612b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241949#discussion_r1262711268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/busybox.nix b/nixos/tests/nixos-test-driver/busybox.nix
> @@ -0,0 +1,16 @@
> +{
> +  name = "Test for NixOS/nixpkgs#241938";

```suggestion
  name = "Test that basic tests work when busybox is installed";
```
