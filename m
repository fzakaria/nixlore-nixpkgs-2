From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: auto-update
Date: Fri, 16 Jun 2023 20:11:58 +0000
Message-ID: <238134.c1595255001@nixpkgs.nixlore.dev>
In-Reply-To: <238134@nixpkgs.nixlore.dev>
References: <238134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238134#issuecomment-1595255001
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde you asked about extensions being removed, here is an example:

```console
> nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
...
1 package removed:
gnome-shell-extension-sur-clock (†4)
...
```
