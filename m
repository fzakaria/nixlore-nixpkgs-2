From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 06 Aug 2020 11:12:41 +0000
Message-ID: <93457.rc466339085@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465862824@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465862824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r466339085
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -38,6 +42,22 @@ let
>      sha256 = "0xw028iqp69j9mxv0kbwraplgkj5i5djdlgf0anpkc5cdbsf96r9";
>    };
>  
> +  aa-teardown = writeShellScript "aa-teardown" ''

I've added a comment explaining that this is like upstream's `aa-teardown`, and why it's much simpler to package it like that.
