From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd does not wait for network device to appear
Date: Wed, 07 Apr 2021 06:34:02 +0000
Message-ID: <98741.c814643226@nixpkgs.nixlore.dev>
In-Reply-To: <98741@nixpkgs.nixlore.dev>
References: <98741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98741#issuecomment-814643226
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [`lib/modules.nix`](https://github.com/NixOS/nixpkgs/blob/4cb48cc25622334f17ec6b9bf56e83de0d521fb7/lib/modules.nix#L718-L724) it seems `mkBefore` has been renamed to `mkOrder`.
