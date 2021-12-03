From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Vala updates 2021-12-02
Date: Fri, 03 Dec 2021 03:19:18 +0000
Message-ID: <148372.c985182395@nixpkgs.nixlore.dev>
In-Reply-To: <148372@nixpkgs.nixlore.dev>
References: <148372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148372#issuecomment-985182395
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 148372` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- xfce.xfce4_dockbarx_plugin

  4 packages built:

- tootle
- vala_0_48
- vala_0_52
- xfce.xfce4-dockbarx-plugin

---

See ofborg result for other platforms.

- `xfce.xfce4_dockbarx_plugin` is an alias of `xfce.xfce4-dockbarx-plugin`.
- For `tootle`, it is possible to fix build with latest vala using the patch from https://github.com/alpinelinux/aports/commit/001bf1ce9695ddb0bbb58b44433d54207c15b0b5.
- For `xfce.xfce4-dockbarx-plugin`, it is possible to build this with latest vala without extra patches.
