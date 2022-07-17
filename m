From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: Use disposable EROFS for store when writableStore = false
Date: Sun, 17 Jul 2022 12:58:33 +0000
Message-ID: <181746.rc922830016@nixpkgs.nixlore.dev>
In-Reply-To: <181746.rc922728957@nixpkgs.nixlore.dev>
References: <181746@nixpkgs.nixlore.dev> <181746.rc922728957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181746#discussion_r922830016
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/includes-to-excludes.py b/nixos/modules/virtualisation/includes-to-excludes.py
> @@ -0,0 +1,70 @@
> [...]
> +def go(list):
> +    s = "("
> +
> +    # Match anything that starts with the wrong letter
> +    letters = dict()
> +
> +    for item in list:
> +        if item == "":

Thank you for your helpful suggestions.
After applying the preceding ones this one doesn't make a difference any more, as only one clause is left anyway :tada:
