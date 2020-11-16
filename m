From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246.6 -> 247
Date: Mon, 16 Nov 2020 13:47:07 +0000
Message-ID: <102355.rc524278315@nixpkgs.nixlore.dev>
In-Reply-To: <102355.rc523747217@nixpkgs.nixlore.dev>
References: <102355@nixpkgs.nixlore.dev> <102355.rc523747217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102355#discussion_r524278315
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -70,6 +71,7 @@
>  , withMachined ? true
>  , withNetworkd ? true
>  , withNss ? true
> +, withOomd ? true

yes, I think we should only enable things which we have integration tests for. We can keep the flag, so it's easier for people to enable it when they want to start working on it (like we did with homed)
