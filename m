From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sun, 14 Mar 2021 16:41:51 +0000
Message-ID: <116292.rc593927934@nixpkgs.nixlore.dev>
In-Reply-To: <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev> <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#discussion_r593927934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -579,6 +579,7 @@ mapAliases ({
>    rocm-runtime-ext = throw "rocm-runtime-ext has been removed, since its functionality was added to rocm-runtime"; #added 2020-08-21
>    rssglx = rss-glx; #added 2015-03-25
>    rssh = throw "rssh has been removed from nixpkgs: no upstream releases since 2012, several known CVEs"; # added 2020-08-25
> +  rtlwifi_new-firmware = throw "rtlwifi_new-firmware has been renamed to rtw88-firmware"; # added 2021-03-14

```suggestion
  rtw88 = rtlwifi_new; # added 2021-03-14
  rtw88-firmware = rtlwifi_new-firmware; # added 2021-03-14
```
