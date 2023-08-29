From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Tue, 29 Aug 2023 22:41:50 +0000
Message-ID: <170919.rc1309419926@nixpkgs.nixlore.dev>
In-Reply-To: <170919.patch.4fab29665b72@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev> <170919.patch.4fab29665b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#discussion_r1309419926
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21559,6 +21561,8 @@ with pkgs;
>      erlang = erlangR22;
>    };
>  
> +  cyrus = callPackage ../servers/mail/cyrus { };

The project's website, source repo and doc are named Cyrus IMAP(d).
Even though it supports more than this protocol, we should probably stick
with the same name.
