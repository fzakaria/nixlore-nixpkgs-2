From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add pantheon team
Date: Mon, 02 Aug 2021 03:26:39 +0000
Message-ID: <121829.rc680630118@nixpkgs.nixlore.dev>
In-Reply-To: <121829.rc680620165@nixpkgs.nixlore.dev>
References: <121829@nixpkgs.nixlore.dev> <121829.rc680620165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121829#discussion_r680630118
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/tumbler.nix b/nixos/modules/services/desktops/tumbler.nix
> @@ -18,8 +18,8 @@ in
>        "")
>    ];
>  
> -  meta = {
> -    maintainers = with maintainers; [ ];

I think tumbler is [part of the XFCE desktop](https://docs.xfce.org/xfce/tumbler/start), but the service is enable by default in both XFCE and Pantheon installations.
