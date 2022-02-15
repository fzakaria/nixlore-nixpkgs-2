From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kappanhang: correct deps
Date: Tue, 15 Feb 2022 15:41:20 +0000
Message-ID: <160172.rc806978983@nixpkgs.nixlore.dev>
In-Reply-To: <160172.rc806849183@nixpkgs.nixlore.dev>
References: <160172@nixpkgs.nixlore.dev> <160172.rc806849183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160172#discussion_r806978983
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/kappanhang/default.nix b/pkgs/applications/radio/kappanhang/default.nix
> @@ -21,5 +21,6 @@ buildGoModule rec {
>      description = "Remote control for Icom radio transceivers";
>      license = licenses.mit;
>      maintainers = with maintainers; [ mvs ];
> +    platforms = platforms.unix;

Thank you. I’ll drop the corresponding commit.
