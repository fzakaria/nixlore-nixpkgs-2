From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Fri, 07 Aug 2020 06:31:48 +0000
Message-ID: <93457.rc466847515@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465862824@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465862824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r466847515
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -38,6 +42,22 @@ let
>      sha256 = "0xw028iqp69j9mxv0kbwraplgkj5i5djdlgf0anpkc5cdbsf96r9";
>    };
>  
> +  aa-teardown = writeShellScript "aa-teardown" ''

Thanks.  I suggest putting the comment inside the shell script, so that it's visible both to someone reading the Nix script that generates the shell script and to someone reading the generated shell script itself without knowing from where it comes.
