From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Thu, 01 Oct 2020 08:58:11 +0000
Message-ID: <98998.rc498089530@nixpkgs.nixlore.dev>
In-Reply-To: <98998.patch.2e52fca7c81f@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev> <98998.patch.2e52fca7c81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#discussion_r498089530
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18580,8 +18580,22 @@ in
>        bzip2 = null;
>      };
>    };
> +  systemdMinimal = systemd.override {

Could we also override the `name`  to be `systemd-minimal`?  This way people will be less confused when they see `systemd-v245` two times in their logs when downloading things from cache
