From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Slim down iso_gnome output size
Date: Sun, 09 Jan 2022 02:07:23 +0000
Message-ID: <154064.c1008212861@nixpkgs.nixlore.dev>
In-Reply-To: <154064@nixpkgs.nixlore.dev>
References: <154064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154064#issuecomment-1008212861
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final size is

```ShellSession
$ nix path-info -Sh /nix/store/dlrbnhgbiarna63ac55g0ffr5afnps1x-squashfs.img
/nix/store/dlrbnhgbiarna63ac55g0ffr5afnps1x-squashfs.img	   2.0G
$ nix path-info -S /nix/store/dlrbnhgbiarna63ac55g0ffr5afnps1x-squashfs.img
/nix/store/dlrbnhgbiarna63ac55g0ffr5afnps1x-squashfs.img	 2142963608
```

I guess we need to increase the limit.
