From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 14:43:14 +0000
Message-ID: <201441.rc1024093802@nixpkgs.nixlore.dev>
In-Reply-To: <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024093802
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -2,7 +2,6 @@

````
Default disabled plug-ins in the package ['test', 'test_ble'] do not match those listed in passthru.defaultDisabledPlugins ['test', 'test_ble', 'invalid']
`````
