From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 7.4.1 -> 7.5.0
Date: Sat, 23 Jan 2021 22:22:49 +0000
Message-ID: <110561.c766188994@nixpkgs.nixlore.dev>
In-Reply-To: <110561@nixpkgs.nixlore.dev>
References: <110561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110561#issuecomment-766188994
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not look like it but I am not 100% sure.

After going through a couple of derivations that use `makeDesktopItem` I don't think it isn't necessary. [Example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/munt/default.nix#L4)

Edit: Error is gone
```
1 package built:
gitkraken
```
