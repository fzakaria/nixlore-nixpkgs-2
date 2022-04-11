From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add notes on additional drivers or firmware
Date: Mon, 11 Apr 2022 19:55:36 +0000
Message-ID: <168306.rc847685142@nixpkgs.nixlore.dev>
In-Reply-To: <168306.patch.9ff1ab4037e2@nixpkgs.nixlore.dev>
References: <168306@nixpkgs.nixlore.dev> <168306.patch.9ff1ab4037e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168306#discussion_r847685142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/building-nixos.chapter.md b/nixos/doc/manual/development/building-nixos.chapter.md
> @@ -30,6 +30,37 @@ To check the content of an ISO image, mount it like so:
> [...]
> +  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
> +}
> +```
> +
> +Then build it like in the example above:
> +
> +```ShellSession
> +$ git clone https://github.com/NixOS/nixpkgs.git

This will be slow for what's likely a one-off.
