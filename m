From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera: build reversed `rastertokpsl` from source, add models
Date: Sun, 09 Apr 2023 08:52:58 +0000
Message-ID: <209561.c1501079045@nixpkgs.nixlore.dev>
In-Reply-To: <209561@nixpkgs.nixlore.dev>
References: <209561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209561#issuecomment-1501079045
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing/commenting, @panicgh!

As far as I recall, I did consider adding a dedicated `rastertokpsl` package but couldn't think of any use for the binary apart from `cups-kyocera`.

I'm happy to add an argument to toggle the use of the reversed `rastertokpsl`. In my opinion, however, this should default to true as the current `nixpkgs` version stopped working. Note that this is likely not an issue related to Nix; see [this Arch thread](https://bbs.archlinux.org/viewtopic.php?id=272961).
