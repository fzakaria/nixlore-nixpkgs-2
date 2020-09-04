From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awesome: add wrapped awesome to systemPackages
Date: Fri, 04 Sep 2020 15:46:46 +0000
Message-ID: <95750.rc483706171@nixpkgs.nixlore.dev>
In-Reply-To: <95750.rc481053388@nixpkgs.nixlore.dev>
References: <95750@nixpkgs.nixlore.dev> <95750.rc481053388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95750#discussion_r483706171
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
> @@ -11,6 +11,9 @@ let
>      " --search " + (getLuaPath path "share") +
>      " --search " + (getLuaPath path "lib")
>    );
> +  awesomeWrapped = (writeScriptBin ".awesome-wrapped" ''

The Idea was to not break anything. On closer inspection, I wouldn't know what could break though. Your reasoning sounds perfectly reasonable to me, so I will adjust accordingly.
