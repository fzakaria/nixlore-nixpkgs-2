From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Wed, 07 Jun 2023 13:19:59 +0000
Message-ID: <236278.rc1221589976@nixpkgs.nixlore.dev>
In-Reply-To: <236278.rc1219827908@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.rc1219827908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1221589976
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/Gemfile.lock b/pkgs/tools/security/ronin/Gemfile.lock
> @@ -1,19 +1,19 @@
>  GEM
>    remote: https://rubygems.org/
>    specs:
> -    activemodel (7.0.4.3)

Yes it is. and it is an input of `bundix`, which is necessary to build the package.
